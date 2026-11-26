# Fase 15 — Arsip

Tujuan: satu zip submission. Kerjakan hanya bila pengguna meminta arsip.

Ikuti skill `package-meja-kota-submission`.

## Isi

Satu folder `MejaKota/` di dalam zip:

- `MejaKota.xcodeproj` tanpa `xcuserdata/`
- `MejaKota/`
- `MejaKotaTests/`
- `Wireframe/`
- `.swiftlint.yml`

## Yang tidak ikut

- `plan/`
- `.cursor/`
- `.git/`
- `.DS_Store`
- `xcuserdata/`
- `DerivedData/` dan `build/`
- zip lain

## Cek

1. `unzip -l` tidak memuat jalur yang dikecualikan.
2. Tidak ada zip di dalam zip.
3. Lima PNG wireframe ada.
4. Salinan proyek di dalam zip berhasil di-build untuk simulator iPhone 16.

Letakkan zip di folder induk workspace, dengan nama `MejaKota-Submission.zip`. Root workspace sudah menjadi root proyek Xcode, jadi zip tidak ditaruh di dalam folder sumber.

## Selesai bila

Zip terbuka menjadi satu folder `MejaKota/` yang berisi proyek Xcode, tes, wireframe, dan `.swiftlint.yml`.

## Status pengerjaan

Selesai. `MejaKota-Submission.zip` di folder induk terbuka menjadi satu folder `MejaKota/` berisi proyek, tes, lima PNG wireframe, dan `.swiftlint.yml`. `unzip -l` tidak memuat `plan/`, `.cursor/`, `.git/`, `.DS_Store`, `xcuserdata/`, atau zip lain. Salinan di dalam zip berhasil di-build untuk simulator iPhone 16 (iOS 18.3.1).
