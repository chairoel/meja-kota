# Fase 3 — Modul Detail

Tujuan: layar detail pindah ke package Detail tanpa mengimpor modul lain.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Navigasi: Cart dan Product.

Catatan itu menaruh perpindahan layar di aplikasi utama lewat closure, supaya dua modul fitur tidak saling mengimpor. Detail Meja Kota mengikuti aturan yang sama terhadap Favorite. Mapper detail menaati `Mapper` di Core. Hapus `.h` dan `.docc` bawaan package.

## Package

Buat `Packages/Detail`. Produknya bernama `Detail`. Dependency: Core lewat path `../Core`, dan Alamofire dengan versi yang sama dengan aplikasi.

Pindahkan ke Detail:

- use case detail dan interactornya
- response, mapper, dan remote data source untuk `GET /detail/{id}`
- `DetailPresenter` dan `DetailView`

Presenter detail butuh status hati. Tambahkan protocol di Core, misalnya kemampuan membaca dan mengubah favorit untuk satu `Restaurant`. `FavoriteInteractor` di aplikasi menjadi conformance protocol itu. Detail hanya melihat protocol Core. Detail tidak mengimpor Favorite, karena modul Favorite belum ada dan tidak boleh saling mengimpor.

Yang dikirim dari daftar ke detail tetap `id`. Closure `(String) -> DetailPresenter` tetap dibuat di `AppContainer`.

## Yang tidak berubah

- Isi detail: nama, gambar, kota, peringkat, deskripsi, alamat, kategori, makanan, minuman, dan ulasan.
- Tombol hati masih menambah dan menghapus favorit.
- Gambar detail tetap memakai `images/large`.

## Cek

1. Jalankan `MejaKotaTests`.
2. Dari daftar, buka Melting Pot. Detail termuat dari id.
3. Hati menambah baris di tab Favorit dan menekan lagi menghapusnya.

## Selesai bila

Berkas detail tidak lagi ada di target aplikasi. Detail tidak mengimpor Home. Alur buka detail dari daftar tetap memakai id saja.

## Belum dikerjakan

Modul Favorite dan Common. CI. Publikasi Core.

## Status pengerjaan

Selesai. Layar detail ada di package Detail, bukan di target aplikasi. Dari daftar, Melting Pot terbuka dengan deskripsi, alamat, dan kategori. Hati menambah baris di Favorit, lalu menekan lagi mengosongkan daftar. Tes MejaKotaTests lulus.
