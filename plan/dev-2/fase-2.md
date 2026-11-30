# Fase 2 — Modul Home

Tujuan: daftar dan pencarian pindah ke package Home. Beranda tetap satu layar.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Siapa yang boleh memanggil siapa dan Package Category.

Yang dipakai dari catatan itu adalah cara memindahkan response, locale atau remote, mapper, dan repository ke modul fitur. Nama kelas The Meals dan endpoint meal tidak disalin. Mapper daftar dan pencarian menaati `Mapper` di Core.

Home tidak mengimpor Detail atau Favorite. Hapus `.h` dan `.docc` bawaan package.

## Package

Buat `Packages/Home`. Produknya bernama `Home`. Dependency: Core lewat path `../Core`, dan Alamofire dengan versi yang sama dengan yang sudah ter-resolve di aplikasi.

Pindahkan ke Home dan jadikan `public` yang perlu dilihat aplikasi:

- use case daftar dan pencarian, beserta interactornya
- response, mapper, dan remote data source untuk `GET /list` dan `GET /search`
- `HomePresenter`, `HomeView`, `RestaurantRow`, dan state tampilan daftar

Host API tetap `https://restaurant-api.dicoding.dev`. Jangan menggandakan kontrak di luar [api-restaurant.md](../api-restaurant.md).

Aplikasi mengimpor `Home`. `AppContainer` membuat use case dan presenter dari tipe Home. Hapus berkas yang sudah pindah dari `MejaKota/`.

## Yang tidak berubah

- Detail, favorit, about, dan tab.
- Kolom pencarian tetap di Beranda, dengan jeda 400 ms dan pembatalan permintaan lama.
- Baris tetap menampilkan nama, gambar, kota, dan peringkat.

## Cek

1. Jalankan `MejaKotaTests`.
2. Di iPhone 16, daftar dari `GET /list` tampil.
3. Kata `kafe` mengganti daftar setelah jeda. Kata kosong mengembalikan daftar awal. Kata yang tidak cocok menampilkan keadaan kosong, bukan kegagalan jaringan.

## Selesai bila

Berkas daftar dan pencarian tidak lagi ada di target aplikasi. Beranda tetap memuat, gagal, dan mencari seperti submission awal.

## Belum dikerjakan

Modul Detail, Favorite, dan Common. CI. Publikasi Core.

## Status pengerjaan

Selesai. Daftar dan pencarian ada di package Home, bukan di target aplikasi. Di iPhone 16 daftar dari API tetap tampil. Kata kafe menampilkan Kafe Kita, Kafein, Kafe Cemara, dan Manis Asam Kafe. Kata kosong mengembalikan daftar awal. Kata yang tidak cocok menampilkan keadaan kosong. Tes MejaKotaTests lulus.
