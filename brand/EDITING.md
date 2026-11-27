---
merek: tuntunly
kiblat_kartu: ["14", "17", "39", "92", "95"]
tempo: "cepat-terstruktur"
teks_kinetik:
  posisi: "tengah kanvas bersih atau menempel pada kartu UI / node maskot peran"
  kata_per_tampil: "1-4"
  gerak_masuk: "variasi berbasis peran (word-rise mask, scale-settle hero, word-pop cepat, HighlighterSweep kutipan) dengan kurva ae-primitives/curves.ts"
kamera: "kamera virtual 2D berpindah antar jangkar pada satu papan dunia (Papan / SpatialAnchorCamera + MotionBlurWrapper), maksimal 2,2 dtk per beat visual"
transisi: "minimal 4 tipe per 30 dtk lewat SceneChain: WhipPanTransition (6-8f), GridFlashReveal (5-7f), FlashCut/InvertFlash (2-4f), card push/wipe, hard cut on downbeat; tanpa crossfade"
sfx: "5 pilar sound design (bed + transisi + tick UI + taktil + aksen), SFXIrfan prioritas utama di baseline 0 dB, dipotong bersih di jeda"
musik: "bed berenergi bersih dan modern (-18 s.d. -22 dB di bawah VO, duck dinamis saat bicara, terbuka di micro-pause)"
---

# Editing Tuntunly

## Arah Visual & Ritme
Menggabungkan **kebersihan UI product launch** (kartu putih di atas `#FEFCF6`, transisi fokus node, micro-cursor & klik taktil) dengan **karakter maskot flat 2D Tuntunly** (`Plan`, `Research`, `Build`, `Review`) dan ketukan editorial cepat (`<= 2,2 dtk` per keadaan visual).

## Aturan Praktis Produksi
1. **Hook 0–3 Detik:** Frame pertama langsung menampilkan aksi UI atau maskot bergerak beserta kata pembuka dan cue audio pemicu.
2. **Aturan 2,2 Detik:** Pecah kalimat VO panjang menjadi micro-beat: perpindahan fokus kamera 2D, pergantian ekspresi maskot, sorotan stabilo, atau *reveal* kartu workflow.
3. **Komponen Resmi:** Seluruh transisi, blur gerak, dan kamera wajib mengimpor `ae-primitives/` + pola `Papan.tsx`, diverifikasi lewat `TYPE-TEST`, `TRANSITION-SHEET`, dan `cek_komposisi.py` sebelum render penuh.
