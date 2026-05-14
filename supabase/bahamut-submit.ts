// supabase/functions/bahamut-submit/index.ts

import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.3";
import { Redis } from "npm:@upstash/redis";

// -----------------------------
// Tip tanımları
// -----------------------------
interface QuotaCheck {
  allowed: boolean;
  remaining?: number;
  quota_limit?: number;
}

// -----------------------------
// Ortam değişkenleri
// -----------------------------
const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const UPSTASH_REDIS_REST_URL = Deno.env.get("UPSTASH_REDIS_REST_URL")!;
const UPSTASH_REDIS_REST_TOKEN = Deno.env.get("UPSTASH_REDIS_REST_TOKEN")!;

const IMAGE_MAX_CHARS = Number(Deno.env.get("IMAGE_MAX_CHARS") ?? 8_000_000);
const IMAGE_MIN_BYTES = Number(Deno.env.get("IMAGE_MIN_BYTES") ?? 100);
const RL_LIMIT_USER = Number(Deno.env.get("RL_LIMIT_USER") ?? 30);
const RL_LIMIT_IP = Number(Deno.env.get("RL_LIMIT_IP") ?? 60);
const RL_WINDOW_SEC = Number(Deno.env.get("RL_WINDOW_SEC") ?? 60);

// -----------------------------
// İstemciler
// -----------------------------
const supabaseAdmin = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY);
const redis = new Redis({
  url: UPSTASH_REDIS_REST_URL,
  token: UPSTASH_REDIS_REST_TOKEN,
});

// -----------------------------
// CORS
// -----------------------------
const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Access-Control-Allow-Headers": "authorization, apikey, content-type",
};

// -----------------------------
// Yardımcı fonksiyonlar
// -----------------------------
function jsonResp(status: number, body: unknown, extraHeaders: Record<string, string> = {}) {
  return new Response(JSON.stringify(body), {
    status,
    headers: {
      ...corsHeaders,
      ...extraHeaders,
      "content-type": "application/json",
    },
  });
}

function makeRequestId(): string {
  return crypto.randomUUID();
}

function parseImageInput(imageBase64OrDataUrl: string): { data: string; mimeType: string } | null {
  const s = String(imageBase64OrDataUrl ?? "").trim();
  if (!s) return null;
  const m = s.match(/^data:(image\/[a-zA-Z0-9.+-]+);base64,(.*)$/);
  if (!m) return null;
  let mimeType = m[1].toLowerCase();
  const data = m[2];
  const allowed = ["image/jpeg", "image/jpg", "image/png", "image/webp"];
  if (!allowed.includes(mimeType)) return null;
  if (mimeType === "image/jpg") mimeType = "image/jpeg";
  try {
    const bin = atob(data);
    if (bin.length < IMAGE_MIN_BYTES) return null;
  } catch {
    return null;
  }
  return { data, mimeType };
}

function getClientIP(req: Request): string {
  const forwarded = req.headers.get("x-forwarded-for");
  if (forwarded) {
    const ips = forwarded.split(",").map((ip) => ip.trim());
    return ips[0] || "unknown";
  }
  return req.headers.get("x-real-ip") || req.headers.get("cf-connecting-ip") || "unknown";
}

async function checkRateLimit(ip: string, userId: string | null, requestId: string): Promise<{ ok: boolean; retryAfter?: number }> {
  const window = RL_WINDOW_SEC;
  const ipKey = `rl:ip:${ip}`;
  try {
    const ipCount = await redis.incr(ipKey);
    if (ipCount === 1) await redis.expire(ipKey, window);
    if (ipCount > RL_LIMIT_IP) {
      const ttl = await redis.ttl(ipKey);
      return { ok: false, retryAfter: ttl > 0 ? ttl : window };
    }
  } catch (err) {
    console.error(`[${requestId}] Redis IP rate limit error:`, err);
  }
  if (userId) {
    const userKey = `rl:user:${userId}`;
    try {
      const userCount = await redis.incr(userKey);
      if (userCount === 1) await redis.expire(userKey, window);
      if (userCount > RL_LIMIT_USER) {
        const ttl = await redis.ttl(userKey);
        return { ok: false, retryAfter: ttl > 0 ? ttl : window };
      }
    } catch (err) {
      console.error(`[${requestId}] Redis user rate limit error:`, err);
    }
  }
  return { ok: true };
}

async function getUserFromBearerToken(authHeader: string | null, requestId: string) {
  if (!authHeader) return { user: null, error: "UNAUTHORIZED_HEADER_MISSING" };
  const token = authHeader.replace(/^Bearer\s+/i, "").trim();
  if (!token) return { user: null, error: "UNAUTHORIZED_TOKEN_MISSING" };
  const supabaseAuthClient = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data, error } = await supabaseAuthClient.auth.getUser(token);
  if (error || !data?.user) {
    console.error(`[${requestId}] Token verification failed:`, error?.message);
    return { user: null, error: "INVALID_TOKEN", details: error?.message };
  }
  return { user: data.user, error: null };
}

// -----------------------------
// Kusursuz Kredi & Abonelik Kontrolü
// -----------------------------
async function checkQuota(userId: string, requestId: string): Promise<QuotaCheck> {
  // 1. Cüzdandaki krediyi (daily_limit) ve manuel Pro durumunu çek
  const { data: usage, error: usageErr } = await supabaseAdmin
    .from("user_usage")
    .select("daily_limit, is_pro")
    .eq("user_id", userId)
    .single();

  if (usageErr || !usage) throw new Error("USAGE_NOT_FOUND");

  // 2. ÖNCE ABONELİK KONTROLÜ: Adam marketten paket satın almış mı?
  const { data: subscription } = await supabaseAdmin
    .from("user_subscriptions")
    .select("is_active")
    .eq("user_id", userId)
    .eq("is_active", true)
    .maybeSingle();

  const isPremium = subscription?.is_active || usage.is_pro;

  // 3. KARAR 1: Kullanıcı Premium ise krediye hiç bakma, kapıları sonuna kadar aç!
  if (isPremium) {
    return { 
      allowed: true, 
      remaining: 9999, // Premium olduğu için sembolik yüksek bir rakam dönüyoruz
      quota_limit: 9999 
    };
  }

  // 4. KARAR 2: Kullanıcı Premium DEĞİLSE, cüzdanında bedava/hediye hak var mı diye bak.
  if (usage.daily_limit > 0) {
    return { 
      allowed: true, 
      remaining: usage.daily_limit,
      quota_limit: usage.daily_limit 
    };
  }

  // 5. SONUÇ: Ne aboneliği var, ne de kredisi kalmış. 403 Hatasını ver!
  return { 
    allowed: false, 
    remaining: 0,
    quota_limit: 0
  };
}

// -----------------------------
// Ana işlev
// -----------------------------
serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return jsonResp(405, { error: "METHOD_NOT_ALLOWED" });

  const requestId = makeRequestId();

  try {
    const body = await req.json().catch(() => null);
    if (!body) return jsonResp(400, { error: "INVALID_JSON" });

    const imageIn = body.imageBase64;
    if (!imageIn || typeof imageIn !== "string") {
      return jsonResp(400, { error: "NO_IMAGE" });
    }

    const img = parseImageInput(imageIn);
    if (!img) return jsonResp(400, { error: "INVALID_IMAGE" });
    if (img.data.length > IMAGE_MAX_CHARS) {
      return jsonResp(413, { error: "IMAGE_TOO_LARGE" });
    }

    const authHeader = req.headers.get("authorization") || req.headers.get("Authorization");
    const authRes = await getUserFromBearerToken(authHeader, requestId);
    if (!authRes.user) {
      return jsonResp(401, { error: authRes.error, details: authRes.details });
    }
    const userId = authRes.user.id;

    const ipAddress = getClientIP(req);
    const rateLimit = await checkRateLimit(ipAddress, userId, requestId);
    if (!rateLimit.ok) {
      return jsonResp(429, { error: "RATE_LIMITED" }, {
        "Retry-After": String(rateLimit.retryAfter || RL_WINDOW_SEC),
      });
    }

    // Sadece kontrol, tüketme
    const quota = await checkQuota(userId, requestId);
    if (!quota.allowed) {
      return jsonResp(403, {
        error: "QUOTA_EXCEEDED",
        remaining: quota.remaining,
        limit: quota.quota_limit,
      });
    }

    // -----------------------------
    // Job kaydı oluştur
    // -----------------------------
    console.log(`[${requestId}] quota passed for user ${userId}`);

    const { data: job, error: jobErr } = await supabaseAdmin
      .from("solve_jobs")
      .insert({
        user_id: userId,
        status: "queued",
        image_base64: img.data,
        mime_type: img.mimeType,
      })
      .select("id")
      .single();

    if (jobErr || !job) {
      console.error(`[${requestId}] solve_jobs insert failed:`, jobErr);
      return jsonResp(500, { error: "JOB_CREATE_FAILED" });
    }

    // -----------------------------
    // Kuyruğa mesaj ekle (pgmq_send)
    // -----------------------------
    console.log(`[${requestId}] Manuel kuyruk ekleme deneniyor: ${job.id}`);

    const { data: msgId, error: queueErr } = await supabaseAdmin.rpc("manual_pgmq_insert", {
      p_queue_name: "solve_jobs_queue",
      p_message: { 
        job_id: job.id,
        user_id: userId,
        created_at: new Date().toISOString(),
      },
    });

    if (queueErr) {
      console.error(`[${requestId}] Manuel insert başarısız:`, queueErr);
      await supabaseAdmin.from("solve_jobs").delete().eq("id", job.id);
      return jsonResp(500, { error: "QUEUE_SEND_FAILED", details: queueErr.message });
    }

    console.log(`[${requestId}] Mesaj başarıyla eklendi, ID: ${msgId}`);
    console.log(`[${requestId}] pgmq_send success for job ${job.id}`);

    // -----------------------------
    // Loglama (arka planda)
    // -----------------------------
    supabaseAdmin
      .from("request_logs")
      .insert({
        request_id: requestId,
        user_id: userId,
        ip_address: ipAddress,
        user_agent: req.headers.get("user-agent") || "unknown",
        function_name: "bahamut-auth",
        success: true,
      })
      .then(({ error }) => {
        if (error) console.error(`[${requestId}] Log write error:`, error.message);
      });

    return jsonResp(200, {
      request_id: requestId,
      job_id: job.id,
      status: "queued",
    });

  } catch (err) {
    console.error(`[${requestId}] Unhandled error:`, err);
    return jsonResp(500, { 
      error: "SYSTEM_BUSY", 
      request_id: requestId 
    });
  }
});