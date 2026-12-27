-- =====================================================================
-- MeggerReport Pro — Tabel Verifikasi QR Online (Supabase)
-- Jalankan sekali di Supabase Dashboard -> SQL Editor -> Run
-- =====================================================================

CREATE TABLE IF NOT EXISTS public.megger_verifications (
  id TEXT PRIMARY KEY,
  ba_number TEXT NOT NULL,
  megger_number TEXT,
  company_name TEXT,
  location TEXT,
  sig TEXT NOT NULL,
  payload JSONB NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_megger_verifications_ba_number
  ON public.megger_verifications (ba_number);

ALTER TABLE public.megger_verifications ENABLE ROW LEVEL SECURITY;

-- Portal verifikasi publik boleh membaca data berdasarkan ID/Nomor BA
DROP POLICY IF EXISTS "Public read megger verifications" ON public.megger_verifications;
CREATE POLICY "Public read megger verifications"
  ON public.megger_verifications
  FOR SELECT
  USING (true);

-- Aplikasi desktop MeggerReport Pro boleh menyimpan & memperbarui data verifikasi
DROP POLICY IF EXISTS "App insert megger verifications" ON public.megger_verifications;
CREATE POLICY "App insert megger verifications"
  ON public.megger_verifications
  FOR INSERT
  WITH CHECK (true);

DROP POLICY IF EXISTS "App update megger verifications" ON public.megger_verifications;
CREATE POLICY "App update megger verifications"
  ON public.megger_verifications
  FOR UPDATE
  USING (true)
  WITH CHECK (true);

-- Wajib di Supabase versi baru: berikan hak akses tabel ke role anon & authenticated
GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE ON TABLE public.megger_verifications TO anon, authenticated;
