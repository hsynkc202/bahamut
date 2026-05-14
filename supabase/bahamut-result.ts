// supabase/functions/bahamut-result/index.ts

import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.3";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;

const supabaseAdmin = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY);

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Access-Control-Allow-Headers": "authorization, apikey, content-type",
};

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

serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "GET" && req.method !== "POST") {
    return jsonResp(405, { error: "METHOD_NOT_ALLOWED" });
  }

  // URL'den veya body'den job_id al
  let jobId: string | null = null;
  if (req.method === "GET") {
    const url = new URL(req.url);
    jobId = url.searchParams.get("job_id");
  } else {
    const body = await req.json().catch(() => null);
    jobId = body?.job_id ?? null;
  }

  if (!jobId) {
    return jsonResp(400, { error: "job_id required" });
  }

  // Kullanıcı doğrulama (isteğe bağlı – kendi job'ını görmesi için)
  const authHeader = req.headers.get("authorization") || req.headers.get("Authorization");
  let userId: string | null = null;
  if (authHeader) {
    const token = authHeader.replace(/^Bearer\s+/i, "").trim();
    if (token) {
      const supabaseAuth = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
        auth: { persistSession: false },
      });
      const { data } = await supabaseAuth.auth.getUser(token);
      userId = data.user?.id || null;
    }
  }

  const { data: job, error } = await supabaseAdmin
    .from("solve_jobs")
    .select("id, user_id, status, result, error, created_at, updated_at")
    .eq("id", jobId)
    .single();

  if (error || !job) {
    return jsonResp(404, { error: "JOB_NOT_FOUND" });
  }

  // İsteğe bağlı: kullanıcı kontrolü – sadece kendi job'ını görebilsin
  if (userId && job.user_id !== userId) {
    return jsonResp(403, { error: "FORBIDDEN" });
  }

  // Hassas alanları temizle
  const { user_id, ...safeJob } = job;

  return jsonResp(200, safeJob);
});