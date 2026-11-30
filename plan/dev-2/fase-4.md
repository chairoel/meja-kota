# Fase 4 — Modul Favorite

Tujuan: daftar favorit dan penyimpanan Realm pindah ke package Favorite.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Package Category untuk locale dan remote.

Yang dipakai adalah pemisahan data sumber per fitur dan aturan `public` untuk tipe yang dibaca aplikasi. `fatalError()` pada method yang tidak dipakai, seperti di latihan kategori, tidak disalin. Method favorit yang sudah ada tetap mengembalikan publisher. Hapus `.h` dan `.docc` bawaan package.

## Package

Buat `Packages/Favorite`. Produknya bernama `Favorite`. Dependency: Core lewat path `../Core`, dan RealmSwift dengan versi yang sama dengan aplikasi.

Pindahkan ke Favorite:

- `FavoriteUseCase` dan `FavoriteInteractor`
- `LocaleDataSource`, protocol-nya, `FavoriteRestaurantObject`, dan record biasa
- `FavoritePresenter` dan `FavoriteView`

Object Realm tidak keluar dari data source modul ini. Publisher tetap mengirim struct, lalu repository atau mapper mengirim `Restaurant` dari Core.

`AppContainer` mendaftarkan `Realm.Configuration` dengan `objectTypes` yang menunjuk ke kelas di modul Favorite. `schemaVersion` tetap 1 bila field object tidak berubah.

Hapus aplikasi Meja Kota dari simulator sebelum menjalankan fase ini. Kelas Realm yang pindah modul tidak terbaca dari berkas database lama.

## Yang tidak berubah

- Tab Favorit menampilkan nama, gambar, kota, dan peringkat.
- Daftar kosong menampilkan "Belum ada restoran favorit."
- Baris bisa dihapus dengan geser.
- Menekan baris membuka detail yang sama, hanya dengan `id`.
- Detail tetap tidak mengimpor Favorite. Aplikasi menyuntikkan interactor favorit ke presenter detail lewat protocol Core.

## Cek

1. Jalankan `MejaKotaTests`, termasuk tes locale favorit.
2. Di iPhone 16 yang aplikasinya baru dihapus, hati pada Melting Pot menambah baris, menekan lagi menghapus, dan baris favorit membuka detail.

## Selesai bila

Kode Realm dan layar favorit ada di package Favorite. Target aplikasi tidak lagi memuat `FavoriteRestaurantObject`.

## Belum dikerjakan

Perampingan aplikasi utama, modul Common, gambar modul, CI, dan publikasi Core.

## Status pengerjaan

Selesai. Kode Realm dan layar favorit ada di package Favorite, bukan di target aplikasi. Tes MejaKotaTests lulus. Di iPhone 16 yang baru dihapus, hati Melting Pot menambah baris, menekan lagi menghapus, dan baris favorit membuka detail.
