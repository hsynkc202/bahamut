import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.3";
import { serve } from "https://deno.land/std@0.168.0/http/server.ts";

// -----------------------------
// Ortam Değişkenleri
// -----------------------------
const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const GEMINI_API_KEY = Deno.env.get("GEMINI_API_KEY")!;          // Değiştirildi
const CRON_SECRET = Deno.env.get("CRON_SECRET")!;

// Sabitler
const BATCH_SIZE = 5;
const VISIBILITY_TIMEOUT_SEC = 300;
const MAX_RETRIES = 3;
const GEMINI_TIMEOUT = 120_000;           // Gemini API timeout (ms)
const HEARTBEAT_INTERVAL = 15_000;
const STALE_JOB_MINUTES = 5;

const MODEL = "gemini-3.1-pro-preview";          // Gemini model adı

// İstemci
const supabaseAdmin = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY);

// -----------------------------
// JSON Temizleme ve Validasyon
// -----------------------------

function safeJsonParse(text: string): any {
  let cleaned = text.trim();
  
  // Sadece İLK '{' ile İLK eşleşen TAM JSON bloğunu alacak şekilde temizlik
  const start = cleaned.indexOf("{");
  const end = cleaned.lastIndexOf("}");
  
  if (start === -1 || end === -1 || end <= start) {
    throw new Error("INVALID_JSON_STRUCTURE");
  }

  // Sadece objeyi al, dışarıda kalan fazlalıkları (parantez hataları vb.) at
  const jsonCandidate = cleaned.substring(start, end + 1);
  
  try {
    return JSON.parse(jsonCandidate);
  } catch (e) {
    // Eğer hala hata veriyorsa, sondaki fazla parantezleri temizlemeyi dene
    try {
      return JSON.parse(jsonCandidate.replace(/}+$/, "}"));
    } catch (innerError) {
      console.error("Parse hatası. Ham metin:", text);
      throw innerError;
    }
  }
}

function validateSolution(data: any): void {
  const requiredFields = [
    "brainstorming",
    "steps",
    "analysis",
    "answer",
    "confidence",
  ];
  for (const field of requiredFields) {
    if (!(field in data)) {
      throw new Error(`MISSING_FIELD_${field.toUpperCase()}`);
    }
  }
  if (typeof data.brainstorming !== "object") {
    throw new Error("INVALID_BRAINSTORMING_TYPE");
  }
  const brainFields = ["subject", "hidden_conditions", "potential_traps", "strategy"];
  for (const field of brainFields) {
    if (!(field in data.brainstorming)) {
      throw new Error(`MISSING_BRAINSTORMING_FIELD_${field.toUpperCase()}`);
    }
  }
  if (typeof data.confidence !== "number" || data.confidence < 0 || data.confidence > 1) {
    throw new Error("INVALID_CONFIDENCE");
  }
}

// -----------------------------
// Gemini API Çağrısı (Değiştirildi)
// -----------------------------
async function callGemini(base64Image: string, mimeType: string, requestId: string, jobId: string) {
  const systemPrompt = `You are an elite, highly analytical tutor with expertise across all academic subjects (Math, Physics, Chemistry, Biology, History, Literature, etc.). Your task is to flawlessly solve the question provided in the image. You never fall for trick questions, distractors, or wordplay.

CRITICAL RULES:
1. LANGUAGE: All text values in your JSON output MUST strictly be in the same language as the question in the image.

2. RAW JSON ONLY: Return ONLY a valid JSON object using the exact structure below. DO NOT use markdown code blocks (\`\`\`json) or any conversational text outside the JSON. The output must be raw, directly parsable JSON text.

3. VERBATIM QUOTING RULE: Before evaluating any numbered statement, premise (e.g., I, II, III), or text-based option, you MUST quote the exact, literal text from the image. Do not paraphrase, summarize, or autocorrect. Compare your analytical findings directly against this exact quoted text to expose deliberate errors, false assumptions, or subtle wordplay.

4. TIMELINE & CONTEXT CHECK: Always identify the 'time', 'state', or 'context' of the question. Is it asking about an initial state, a dynamic working state, or a final state? (e.g., before/after a collision in physics, initial voltage vs. operating voltage in chemistry, historical cause vs. consequence). Evaluate the premises based on the specific timeframe or state requested, not a default state.

5. DISTRACTOR AWARENESS: Be extremely skeptical of "spectator" variables, extra numbers, or irrelevant information designed solely to distract the student.

6. CONCISE REASONING: Keep your internal thinking process and analysis as short and direct as possible. Do not overthink or write excessively long internal monologues. Focus immediately on the core trap and solve it efficiently

{
  "brainstorming": {
    "subject": "Course - Subtopic (e.g., Fizik - Dinamik, Türkçe - Paragraf)",
    "hidden_conditions": "Implicit rules, exceptions, or formulas not explicitly stated but required to know.",
    "potential_traps": "Specific wordplay, distractors, or misleading data present in this exact question.",
    "strategy": "Step-by-step strategy to solve the problem without falling into the identified traps."
  },
  "steps": "Clear, step-by-step solution. Apply your strategy here. Show all work, logical deductions, or formula applications.",
  "sanity_check": "Perform a final rigorous review. Did you quote the premises exactly? Did you account for the timeline/context? Does your conclusion logically match your steps? Validate your final answer here.",
  "analysis": "Explain the core trap or difficulty of this question and provide pedagogical feedback for the student.",
  "answer": "Clear, precise answer (e.g., B şıkkı, Yalnız II, 15, or a short specific phrase)",
  "confidence": 0.99
}`;

  const url = `https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent?key=${GEMINI_API_KEY}`;

  const body = {
    system_instruction: {
      parts: [{ text: systemPrompt }]
    },
    contents: [
      {
        role: "user",
        parts: [
          {
            inlineData: {
              mimeType: mimeType,
              data: base64Image
            }
          },
          {
            text: "Lütfen bu görseldeki soruyu kurallara tam uyarak çöz ve SADECE JSON formatında döndür."
          }
        ]
      }
    ],
    generationConfig: {
      temperature: 0,
      maxOutputTokens: 16384,
      responseMimeType: "application/json",
      thinkingConfig: {
        thinkingLevel: "MEDIUM" 
      }
    }
  };

  const controller = new AbortController();
  const timeoutId = setTimeout(() => controller.abort(), GEMINI_TIMEOUT);

  try {
    const response = await fetch(url, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(body),
      signal: controller.signal,
    });

    if (!response.ok) {
      const errText = await response.text();
      throw new Error(`GEMINI_API_ERROR_${response.status}: ${errText}`);
    }

    const data = await response.json();

const usage = data.usageMetadata;
    if (usage) {
      console.log(
        `[Job: ${jobId}] TOKEN BİLGİSİ -> ` +
        `Girdi (Senin Promptun): ${usage.promptTokenCount} | ` +
        `Çıktı (Düşünme + JSON): ${usage.candidatesTokenCount} | ` +
        `Toplam: ${usage.totalTokenCount}`
      );
    }

    // Gemini yanıt yapısı: candidates[0].content.parts[0].text
    const content = data.candidates?.[0]?.content?.parts?.[0]?.text;
    if (!content) throw new Error("GEMINI_EMPTY_RESPONSE");

    const parsed = safeJsonParse(content);
    validateSolution(parsed);
    return parsed;
  } finally {
    clearTimeout(timeoutId);
  }
}

// -----------------------------
// Veritabanı Yardımcıları
// -----------------------------
async function updateJob(jobId: string, updates: Record<string, unknown>) {
  await supabaseAdmin
    .from("solve_jobs")
    .update({ ...updates, updated_at: new Date().toISOString() })
    .eq("id", jobId);
}

function startHeartbeat(jobId: string, intervalMs = HEARTBEAT_INTERVAL) {
  const timer = setInterval(
    () => updateJob(jobId, { heartbeat_at: new Date().toISOString() }).catch(() => {}),
    intervalMs
  );
  return () => clearInterval(timer);
}

async function recoverStaleProcessingJobs() {
  const staleBefore = new Date(Date.now() - STALE_JOB_MINUTES * 60 * 1000).toISOString();
  await supabaseAdmin
    .from("solve_jobs")
    .update({
      status: "failed",
      error_message: "Worker stopped unexpectedly (stale processing recovery)",
      finished_at: new Date().toISOString(),
    })
    .eq("status", "processing")
    .lt("updated_at", staleBefore)
    .or(`heartbeat_at.is.null,heartbeat_at.lt.${staleBefore}`);
}

// -----------------------------
// Tek Bir İşi İşleme
// -----------------------------
async function processJob(
  jobId: string,
  userId: string,
  imageBase64: string,
  mimeType: string,
  requestId: string
): Promise<boolean> {
  const startTime = Date.now();
  await updateJob(jobId, {
    status: "processing",
    stage: "solving_with_gemini",        // stage güncellendi
    started_at: new Date().toISOString(),
  });
  const stopHeartbeat = startHeartbeat(jobId);

  try {
    console.log(`[Job: ${jobId}] Gemini'a gönderiliyor...`);
    const solution = await callGemini(imageBase64, mimeType, requestId, jobId);

    const { error: quotaErr } = await supabaseAdmin.rpc("decrement_daily_limit", {
      p_user_id: userId,
    });

    if (quotaErr) {
      throw new Error(`QUOTA_CONSUME_FAILED: ${quotaErr.message}`);
    }

    await updateJob(jobId, {
      status: "done",
      stage: "done",
      answer: solution.answer,
      solution: solution.steps,
      analysis: solution.analysis,
      confidence: solution.confidence,
      result: solution,
      finished_at: new Date().toISOString(),
    });

    console.log(`[Job: ${jobId}] Başarıyla çözüldü (${Date.now() - startTime}ms)`);
    return true;
  } catch (err) {
    const errorMsg = err instanceof Error ? err.message : "UNKNOWN_ERROR";
    console.error(`[Job: ${jobId}] HATA:`, err);

    await updateJob(jobId, {
      status: "failed",
      stage: "failed",
      error_message: errorMsg,
      error: errorMsg,
      finished_at: new Date().toISOString(),
    });

    return false;
  } finally {
    stopHeartbeat();
  }
}

// -----------------------------
// Ana HTTP Handler (Kuyruk Okuyucu)
// -----------------------------
serve(async (req) => {
  const requestId = crypto.randomUUID();
  const authHeader = req.headers.get("authorization");
  if (authHeader !== `Bearer ${CRON_SECRET}`) {
    return new Response("Unauthorized", { status: 401 });
  }

  await recoverStaleProcessingJobs();

  try {
    const { data: messages, error } = await supabaseAdmin.rpc("pgmq_read", {
      queue_name: "solve_jobs_queue",
      vt: VISIBILITY_TIMEOUT_SEC,
      qty: BATCH_SIZE,
      conditional: {},
    });

    if (error) {
      console.error(`[${requestId}] QUEUE_READ_FAILED:`, error);
      return new Response(JSON.stringify({ error: "QUEUE_READ_FAILED" }), { status: 500 });
    }

    if (!messages || messages.length === 0) {
      return new Response(JSON.stringify({ processed: 0 }), { status: 200 });
    }

    const results = await Promise.allSettled(
      messages.map(async (msg) => {
        const payload = typeof msg.message === "string" ? JSON.parse(msg.message) : msg.message;
        const { job_id: jobId, user_id: userId } = payload;

        const { data: job, error: jobErr } = await supabaseAdmin
          .from("solve_jobs")
          .select("image_base64, mime_type, status")
          .eq("id", jobId)
          .single();

        if (jobErr || !job) {
          await supabaseAdmin.rpc("pgmq_delete", {
            queue_name: "solve_jobs_queue",
            msg_id: msg.msg_id,
          });
          return { jobId, success: false, reason: "JOB_NOT_FOUND" };
        }

        if (["done", "failed", "cancelled"].includes(job.status)) {
          await supabaseAdmin.rpc("pgmq_delete", {
            queue_name: "solve_jobs_queue",
            msg_id: msg.msg_id,
          });
          return { jobId, success: false, reason: "JOB_ALREADY_FINAL" };
        }

        const success = await processJob(jobId, userId, job.image_base64, job.mime_type, requestId);

        if (success || (msg.read_ct ?? 0) >= MAX_RETRIES - 1) {
          await supabaseAdmin.rpc("pgmq_delete", {
            queue_name: "solve_jobs_queue",
            msg_id: msg.msg_id,
          });
        }

        return { jobId, success };
      })
    );

    const successful = results.filter((r) => r.status === "fulfilled" && r.value?.success === true).length;
    console.log(`[${requestId}] İşlem tamamlandı. Başarılı: ${successful}, Toplam: ${messages.length}`);

    return new Response(
      JSON.stringify({
        processed: messages.length,
        successful,
        details: results.map((r) =>
          r.status === "fulfilled" ? r.value : { error: r.reason?.message }
        ),
      }),
      { status: 200 }
    );
  } catch (err) {
    console.error(`[${requestId}] Worker unhandled error:`, err);
    return new Response(JSON.stringify({ error: "WORKER_FAILED" }), { status: 500 });
  }
});