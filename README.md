Bahamut, karmaşık STEM (Bilim, Teknoloji, Mühendislik, Matematik) sorularını çözmek için tasarlanmış, yüksek ölçeklenebilirliğe sahip bir mobil platformdur.

🧠 Mimari Yaklaşım (Neuro-Symbolic AI)
Bahamut, sadece bir yapay zeka istemcisi değildir. Halüsinasyonları önlemek için hibrit bir doğrulama sistemi kullanır:

Asenkron Kuyruk Yönetimi: İstekler doğrudan API'ye gitmez; Supabase Edge Functions üzerinden bir Queue yapısına yazılır.

Worker-Consumer Yapısı: Arka planda çalışan Deno tabanlı worker'lar, kuyruğu eriterek LLM (Gemini/DeepSeek) yanıtlarını alır.

Deterministik Doğrulama: Elde edilen matematiksel sonuçlar, sembolik matematik motorları ile doğrulanarak güvenilirlik skoru oluşturulur.

🛠️ Teknik Yığın (Tech Stack)
Frontend: Flutter

Backend: Supabase (Edge Functions, Deno)

AI/ML: Google Gemini 

Veri Tabanı & Kuyruk: PostgreSQL, PGMQ, Redis (Rate Limiting)
