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

Selesai. `MejaKota-Submission-Akhir.zip` di folder induk terbuka menjadi satu folder `MejaKota/` berisi proyek, package Home, Detail, Favorite, dan Common, tes, enam PNG wireframe, `.swiftlint.yml`, dan `.github/workflows/build.yml`. `unzip -l` tidak memuat `plan/`, `.cursor/`, `.git/`, `.DS_Store`, `xcuserdata/`, `Packages/Core/`, atau zip lain. Salinan di dalam zip berhasil di-build untuk simulator iPhone 16 (iOS 18.3.1).

Teks kolom Catatan:

Meja Kota adalah katalog restoran. Daftar memakai GET /list. Pencarian memakai GET /search?q= pada tab Beranda: kata yang diketik masuk ke PassthroughSubject, menunggu 400 milidetik, lalu permintaan sebelumnya dibatalkan. Hasil kosong menampilkan kalimat kosong, bukan error. Tujuannya agar katalog bisa menemukan restoran tertentu, bukan hanya menampilkan satu halaman default. Detail memakai GET /detail/{id}. Favorit disimpan di Realm. About menampilkan Chairul Amri dan foto asli.

CI yang lulus untuk commit terakhir di main: https://github.com/chairoel/meja-kota/actions/runs/46551964802. Modul Core diambil dari https://github.com/chairoel/meja-kota-core tag 1.0.0.

Saran yang dikerjakan: tampilan, fitur pencarian, generic protocol, localization di modul Common, XCTest, CI dengan tes, code coverage, dan SwiftLint, serta gambar hubungan modul di Wireframe/modul.png. Lima PNG layar tidak berubah karena tidak ada fitur layar baru.
