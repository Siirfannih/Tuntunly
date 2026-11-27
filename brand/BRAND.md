---
merek: Tuntunly
slug: tuntunly
bahasa: [en, id]
warna:
  latar: "#0F1110"
  latar_terang: "#EAE6E0"
  teks: "#FBF8E0"
  teks_terang: "#282427"
  aksen: "#FBE246"
  aksen_2: "#F1A748"
  aksen_3: "#DE7DBA"
  aksen_4: "#0CCE4E"
  zona_merek: "#2536A3"
huruf:
  judul:       {keluarga: "Geist", bobot: 700, file: aset/font/geist-latin-700-normal.woff2}
  isi:         {keluarga: "Geist", bobot: 400, file: aset/font/geist-latin-400-normal.woff2}
  huruf_kedua: {keluarga: "JetBrains Mono", peran: "label sistem (nama file, perintah CLI, dan angka hasil cek)", frekuensi: "label sudut dan anotasi"}
  data:        {keluarga: "JetBrains Mono", bobot: 700, file: aset/font/jetbrains-mono-latin-700-normal.woff2}
logo:
  terang: "logo/tuntunly-wordmark-light.svg"
  gelap:  "logo/tuntunly-wordmark-dark.svg"
  ruang_kosong_min: "16 px"
format_utama: ["16:9 1920x1080", "4:5 1080x1350", "9:16 1080x1920"]
---

# Tuntunly

## Siapa dan untuk siapa
Tuntunly (*The work behind your best work.*) adalah workflow kreatif terbuka yang dipasang langsung ke AI coding agent (Claude Code, Codex, Gemini, Cursor) untuk mengubah agent menjadi co-editor yang disiplin dalam empat langkah: **Plan → Research → Build → Review**.

## Dunia visual & warna
- **Dunia utama gelap (`>= 70%` durasi):** latar polos arang pekat `#0F1110` dengan tinta krem hangat `#FBF8E0` (kontras `17,7 : 1`; menghindari putih murni agar tidak jatuh ke kombinasi biru + putih).
- **Jeda terang:** kanvas krem hangat `#EAE6E0` dengan tinta gelap `#282427` (kontras `12,3 : 1`) untuk adegan jeda seperti *"You stay the director."* dan perbandingan bukti.
- **Empat aksen jenuh terukur (`<= 6%` luas frame per warna):**
  - **Plan (`#FBE246`):** Kuning (`14,5 : 1` di gelap) — label dan tag langkah 1.
  - **Research (`#F1A748`):** Oranye (`9,4 : 1` di gelap) — label dan tag langkah 2.
  - **Build (`#DE7DBA`):** Pink datar solid (`7,0 : 1` di gelap) — label dan tag langkah 3.
  - **Review (`#0CCE4E`):** Hijau (`9,0 : 1` di gelap) — label dan tag langkah 4, tanda `PASS`, dan CTA.
- **Zona merek sudut (`#2536A3` ke `#0CCE4E`):** hanya muncul sebagai satu zona sudut yang tegas pada pembuka-penutup merek.

## Huruf di layar video
1. **Kalimat & UI Copy:** `Geist` bobot `400` (`24–72 px` @1080, seragam per baris, maksimal 2 baris per kemunculan).
2. **Hero / Judul:** `Geist` bobot `600–700` (`96–220 px` @1080).
3. **Label Sistem (peran tunggal):** `JetBrains Mono` bobot `700` dalam huruf kapital kecil untuk nama file, perintah CLI, dan angka hasil cek. Tanpa serif.

## Material, logo & maskot
- **Satu sistem material:** pil datar dengan radius penuh dan border `1 px`, tanpa efek kaca dan tanpa glow 3D. Pola titik (*dot grid*) hanya muncul saat kamera melihat di balik frame.
- **Wordmark utama:** `logo/tuntunly-wordmark-dark.svg` (di `#0F1110`) dan `logo/tuntunly-wordmark-light.svg` (di `#EAE6E0`). Aset maskot 2D opsional (`TuntunlyBuddy.tsx`) tetap tersedia terpisah di `mascot/`.
- **Kepemilikan aset:** seluruh tampilan UI di layar adalah aset proyek nyata (repo, terminal kode, storyboard, bukti A/B).

## Suara merek
Tenang, konkret, dan berbasis bukti: *"Start with your agent. Your subscription. Your taste."*

## Boleh dan jangan
- **Boleh:** tipografi hero `Geist`, callout penunjuk (`titik + garis + pil`), pohon file berbasis hierarki opasitas, UI kode vektor tajam saat di-zoom, dan bukti A/B sejujurnya.
- **Jangan:** pita subtitle di bawah, pengulangan teks dua lapis, diagram alur kaku ala PPT, gambar robot/kompas klise, atau logo merek pihak ketiga dari moodboard.
