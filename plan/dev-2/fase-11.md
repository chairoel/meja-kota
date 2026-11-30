# Fase 11 — Arsip submission akhir

Tujuan: satu zip submission akhir. Kerjakan hanya bila pengguna meminta arsip.

## Baca dulu

[submission-akhir.md](../submission-akhir.md), bagian Berkas yang dikirim, Kolom Catatan, dan Cek terakhir sebelum arsip.

[materi-ci.md](../materi-ci.md) hanya dipakai untuk menuliskan tautan run yang lulus. [materi-modularization.md](../materi-modularization.md) hanya dipakai untuk menuliskan tautan repository Core.

Ikuti batas berkas di [submission-akhir.md](../submission-akhir.md).

## Isi

Satu folder `MejaKota/` di dalam zip:

- `MejaKota.xcodeproj` tanpa `xcuserdata/`
- `MejaKota/`
- `Packages/Home`, `Packages/Detail`, `Packages/Favorite`, dan `Packages/Common`
- `MejaKotaTests/`
- `Wireframe/`, termasuk lima PNG layar dan `modul.png`
- `.swiftlint.yml`
- `.github/workflows` bila workflow CI ada di proyek

Folder `Packages/Core` tidak ikut, karena Core diambil dari GitHub.

## Yang tidak ikut

- `plan/`
- `.cursor/`
- `.git/`
- `.DS_Store`
- `xcuserdata/`
- `DerivedData/` dan `build/`
- zip lain
- folder `Pods`, bila ada dan membuat zip melewati 25 MB

## Cek

1. `unzip -l` tidak memuat jalur yang dikecualikan.
2. Tidak ada zip di dalam zip.
3. Lima PNG layar dan `Wireframe/modul.png` ada.
4. Salinan proyek di dalam zip berhasil di-build untuk simulator iPhone 16.
5. Siapkan teks kolom Catatan: tautan run CI yang lulus, tautan repository Core, deskripsi pencarian, daftar saran yang dikerjakan, dan kalimat bahwa wireframe layar tidak berubah karena tidak ada fitur layar baru.

Letakkan zip di folder induk workspace, dengan nama `MejaKota-Submission-Akhir.zip`. Jangan menimpa `MejaKota-Submission.zip` dari submission awal.

## Selesai bila

Zip terbuka menjadi satu folder yang berisi proyek Xcode, package lokal, tes, wireframe, dan konfigurasi CI. Salinan itu berhasil di-build. Tautan CI dan tautan Core sudah tertulis untuk kolom Catatan.

## Status pengerjaan

Belum dikerjakan.
