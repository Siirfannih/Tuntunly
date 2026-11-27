---
merek: tuntunly
kiblat_kartu: ["80", "65", "M19"]
tempo: "tenang-terukur"
teks_kinetik:
  posisi: "tengah kanvas polos atau menempel pada callout/artefak; tanpa pita subtitle bawah"
  kata_per_tampil: "1-3"
  gerak_masuk: "mode per beat (TEKS, VISUAL, MENYATU); kata terbuka lewat mask saat kamera tiba (kartu 80), tanpa pengulangan dua lapis"
kamera: "kamera virtual berjalan titik ke titik pada kanvas (kartu 80) atau menyelam lewat satu pil/ikon dengan whip & motion blur (kartu 65); tidak diam penuh > 4 dtk"
transisi: "peralihan babak lewat pergantian nilai gelap (#0F1110) ke terang (#EAE6E0), state morph (kartu M19), dan dive UI (kartu 65); tanpa crossfade"
sfx: "5 pilar sound design dari pustaka SFXIrfan per peran (pop lembut pil, ketik prompt/terminal, whoosh dive kartu 65, notif PASS, aksen hero); level VO ~ -16 LUFS"
musik: "bed tenang dan stabil mengikuti tempo VO 2,4-2,7 kata/dtk (-22 s.d. -25 LUFS di bawah VO, true peak <= -1 dBTP, tanpa loudnorm global)"
---

# Editing Tuntunly

## Racikan Kartu Mekanik (`pilih_kartu.py`)
1. **80 · Camera-Walk Word Canvas:** kanvas tunggal di mana kamera berjalan dari titik ke titik dengan kurva berat dan kata terbuka lewat mask tepat saat kamera tiba (`B1–B6`, `B13–B15`).
2. **65 · Camera Dive Into UI:** kamera menyelam lewat satu pil/ikon/tombol dengan whip dan motion blur menuju adegan berikutnya (`B7`, `B9`, peralihan `B10–B11`).
3. **M19 · SaaS Flow Scaffold & State Morph:** kekacauan berubah jadi sistem lewat perubahan keadaan ruang; hanya satu pil yang aktif dan besar per ketukan sementara tiga lainnya mengecil dan meredup (`B10–B11`, peralihan `B4 → B5`).

## Aturan Nol Regresi
- Tidak ada pita subtitle di bawah dan tidak ada kata yang diulang dua lapis.
- UI repo dan terminal dibangun ulang sebagai kode vektor tajam (bukan screenshot statis saat di-zoom); hanya frame hasil A/B tampil apa adanya.
- Semua angka metrik di layar berasal dari cek asli (`negatif_cek.py`, `kt_check.py`, `cut_check.py`, `voice_level.py`).
