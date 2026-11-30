# Fase 5 — Aplikasi utama hanya merakit

Tujuan: target `MejaKota` tinggal menjadi composition root dan layar About.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Aplikasi utama pada studi kasus The Meals, dan Embed pada latihan gambar.

Aplikasi utama yang merakit modul dan mengatur routing. Bila Xcode menampilkan pilihan embed untuk product package, product yang dipakai langsung oleh aplikasi utama memakai Embed & Sign. Product yang hanya dipakai package lain memakai Do Not Embed bila product itu sudah ikut aplikasi utama. Ini mencegah kesalahan code signing saat arsip.

## Yang tinggal di aplikasi

- `MejaKotaApp` dan `ContentView` untuk tab
- `AboutView`
- `AppContainer` dan helper resolve Swinject
- aset `profilePhoto` dan ikon aplikasi

`AppContainer` mengimpor Core, Home, Detail, dan Favorite. View fitur tidak membuat presenter. Presenter tidak membuat use case. Use case tidak membuat repository.

## Yang sudah tidak ada di `MejaKota/`

- model domain
- remote data source, response, dan mapper
- locale data source dan object Realm
- presenter serta view Home, Detail, dan Favorite

Navigasi antar modul ditulis di aplikasi utama. Home tidak membuka tipe Detail secara langsung bila itu membuat Home mengimpor Detail. Aplikasi yang memasang tujuan navigasi, sama seperti closure layar pada latihan kelas.

## Cek

1. Jalankan `MejaKotaTests`.
2. Di iPhone 16, jalankan alur daftar, cari, detail, hati, favorit kosong, dan tentang.
3. Pastikan About masih menampilkan Chairul Amri dan foto `profilePhoto` tanpa jaringan.

## Selesai bila

Empat halaman dan pencarian berjalan. Target aplikasi tidak memuat data source Alamofire atau Realm. About tetap di aplikasi utama.

## Belum dikerjakan

Localization, gambar modul, CI, dan publikasi Core.

## Status pengerjaan

Selesai. Target aplikasi hanya merakit layar dan About. Sisa `ViewState` dan `StatusContent` di `MejaKota/` dihapus. `AppContainer` tidak lagi menarik `Alamofire.Session`. Tes `MejaKotaTests` lulus. Di iPhone 16, daftar tampil, kata kafe mengganti daftar, Melting Pot membuka detail, hati menambah lalu menghapus, favorit kosong menampilkan kalimat kosong, dan Tentang menampilkan Chairul Amri serta foto `profilePhoto`.
