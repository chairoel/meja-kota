# Fase 1 — Proyek bisa dijalankan

Tujuan: proyek Xcode baru terbuka di simulator yang sudah terpasang.

Fase ini membuat aplikasi kosong. Layar tetap hello. Package, wireframe, layer, dan empat halaman menyusul di fase berikutnya.

## Proyek yang sudah ada

Proyek sudah berada di root workspace. Jangan membuat folder `MejaKota/` baru untuk membungkus `.xcodeproj`.

```text
MejaKota.xcodeproj
MejaKota/
MejaKotaTests/
```

Target tes `MejaKotaTests` belum ada. Tambahkan pada fase ini. Storage tetap None. Jangan memakai template Core Data.

## Ubah pengaturan build

Untuk konfigurasi Debug dan Release, pada proyek dan target aplikasi:

- `IPHONEOS_DEPLOYMENT_TARGET = 18.0`
- Bundle identifier target aplikasi: `com.chairulamri.MejaKota`
- Display Name: `Meja Kota`
- `TARGETED_DEVICE_FAMILY = 1`

Jangan menambah package pada fase ini.

## Bersihkan template

- Hapus `import Playgrounds` dan blok `#Playground` bila template membawanya.
- Pertahankan satu teks hello dan satu `#Preview`.
- Satu tipe `@main` saja, `MejaKotaApp`.
- Hapus komentar bawaan template yang tidak menjelaskan keputusan.

## Cek di simulator

1. Pilih simulator iPhone 16.
2. Bangun dan jalankan skema `MejaKota`.
3. Aplikasi terbuka dan menampilkan teks hello, tanpa crash.

## Selesai bila

Aplikasi terbuka di iPhone 16 dan menampilkan teks hello tanpa crash. Deployment target proyek serta target aplikasi adalah 18.0. Bundle identifier adalah `com.chairulamri.MejaKota`. Display Name adalah Meja Kota.

## Belum dikerjakan

Wireframe, package, domain, data, daftar, detail, favorit, about, dan pencarian.

## Status pengerjaan

Selesai. Aplikasi terbuka di simulator iPhone 16 dan menampilkan "Hello, world!" tanpa crash. Deployment target proyek serta target aplikasi adalah 18.0. Bundle identifier adalah `com.chairulamri.MejaKota`. Display Name adalah Meja Kota.
