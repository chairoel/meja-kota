# Fase 7 — Gambar hubungan modul

Tujuan: satu gambar lo-fi yang menunjukkan hubungan modul dengan aplikasi utama.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Dua pendekatan dan Yang dibawa dari rangkuman.

Gambar ini memenuhi saran "gambar hubungan antara modul dan aplikasi utama". Bentuknya kotak dan panah, seperti diagram pendekatan modul di catatan itu, bukan tangkapan layar aplikasi.

Gambar ini tambahan untuk saran penilaian. Lima PNG layar submission awal tetap ada dan tidak diganti, karena tidak ada fitur layar baru.

## Berkas

Simpan PNG di `Wireframe/modul.png`.

Gambar berupa kotak dan panah, bukan tangkapan layar aplikasi jadi dan bukan storyboard Xcode.

Kotak yang wajib ada:

- Aplikasi utama, berisi About, tab, dan injection
- Home, berisi daftar dan pencarian
- Detail
- Favorite
- Common
- Core

Arah panah mengikuti dependency yang sudah dibuat:

- Aplikasi utama memakai Home, Detail, Favorite, dan Common.
- Home, Detail, dan Favorite memakai Core.
- Detail tidak menunjuk ke Favorite. Hubungan hati dijelaskan sebagai injection dari aplikasi utama.
- Common tidak memakai Core.

## Selesai bila

`Wireframe/modul.png` ada, bisa dibuka, dan panahnya sesuai dependency package yang sudah terpasang.

## Belum dikerjakan

CI dan publikasi Core.

## Status pengerjaan

Selesai. `Wireframe/modul.png` berisi kotak dan panah hubungan modul. Aplikasi utama memakai Home, Detail, Favorite, Common, dan Core. Home, Detail, dan Favorite memakai Common dan Core. Detail tidak menunjuk ke Favorite. Common tidak memakai Core. Lima PNG layar tidak diganti.
