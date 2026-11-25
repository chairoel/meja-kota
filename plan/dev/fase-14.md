# Fase 14 — Poles tampilan

Tujuan: layar nyaman dibaca dan saran penilaian yang tersisa terpenuhi.

## Yang dicek

- Jarak tepi minimal 16 pt. Jarak di dalam baris 12 pt.
- Tint tab, navigasi, dan tombol "Coba Lagi" memakai terracotta. Teks judul dan isi tetap warna sistem.
- Tidak ada teks yang menimpa foto tanpa lapisan di belakangnya.
- Gambar daftar dan detail punya placeholder saat belum datang.
- Loading, gagal, daftar kosong, dan favorit kosong masih punya kalimat.
- Dynamic Type tidak memotong tombol hati atau membuat dua baris bertumpuk pada ukuran aksesibilitas terbesar yang masih muat di iPhone 16 potret.
- Import yang tidak terpakai dihapus.
- Tidak ada `print` sisa, komentar template, atau force unwrap di jalur data.

## Yang dijalankan ulang

1. Daftar dari `/list`.
2. Buka satu detail.
3. Tambah favorit, lihat tab Favorit, hapus dengan hati dan dengan geser.
4. Cari satu kata, lalu kosongkan kolom.
5. Buka Tentang.
6. Jalankan tes `MejaKotaTests`.

## Selesai bila

Kelima alur itu bekerja di iPhone 16 dan tes domain lulus. Tidak ada komponen yang saling bertumpuk pada potret.

## Belum dikerjakan

Arsip zip.

## Status pengerjaan

Selesai. Di iPhone 16, daftar, detail, hati, geser hapus, cari, dan Tentang berjalan. Tab, tombol navigasi, dan Cancel memakai terracotta. Teks judul tetap warna sistem. MejaKotaTests lulus.
