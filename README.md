# Portal Verifikasi Digital — CV. Tri Hasta Tunggalindo

Portal web statis khusus untuk menampilkan hasil scan **QR Code Berita Acara & Laporan Hasil Uji Megger** (MeggerReport Pro).

## Deploy ke Vercel

1. Hubungkan proyek Vercel ke repositori GitHub **`anggasastra/tht-verify-portal`**.
2. Biarkan **Root Directory** kosong (root repositori) dan Framework Preset **Other**.
3. `vercel.json` sudah mengaktifkan `cleanUrls: true` sehingga kompatibel penuh dengan link QR lama (`/?id=...`, `/?z=...`, `/?d=...`) maupun `/verify`.
