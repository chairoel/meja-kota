# Keputusan yang sudah dikunci

## Aplikasi

- Nama proyek Xcode: `MejaKota`
- Nama yang tampil di bawah ikon dan di judul navigasi: Meja Kota
- Bundle identifier: `com.chairulamri.MejaKota`
- iOS Deployment Target: 18.0
- Perangkat: iPhone. `TARGETED_DEVICE_FAMILY` target `1`
- Antarmuka: SwiftUI
- Bahasa tampilan: Indonesia
- Bahasa identifier, tipe, dan nama berkas: Inggris
- Arah warna: latar dan teks warna sistem. Aksen terracotta dipakai sedikit pada tint tab, navigasi, dan tombol coba lagi
- Root proyek Xcode adalah root workspace ini. Sumber aplikasi ada di `MejaKota/`, sejajar dengan `MejaKota.xcodeproj`. Kode Rak Gim dan proyek contoh TheMealsApp tidak disalin

Tema katalog gim RAWG tetap sah untuk kelas ini. Keputusan yang dikunci untuk submission ini adalah katalog restoran, dengan nama yang berbeda dari Rak Gim.

## Empat halaman, plus pencarian di Beranda

1. Beranda: list dinamis dari `GET /list`. Setiap baris menampilkan nama, gambar, kota, dan peringkat. Di layar yang sama ada kolom pencarian.
2. Detail: terbuka saat satu baris ditekan. Yang dikirim hanya `id`. Data tambahan diminta ke `GET /detail/{id}`. Layar menampilkan ulang nama, gambar, kota, dan peringkat, lalu menambah deskripsi, alamat, kategori, makanan, minuman, dan ulasan.
3. Favorit: list restoran yang disimpan di Realm. Isi baris sama dengan Beranda. Menekan baris membuka detail yang sama, hanya dengan `id`.
4. About: identitas pembuat. Nama dan foto asli langsung terlihat.

Pencarian ikut dirancang dari awal karena wireframe harus sesuai dengan fitur yang dibuat. Kolom pencarian ada di Beranda, bukan tab keempat.

## About

Nama yang sudah dikonfirmasi pengguna pada keputusan Rak Gim: Chairul Amri. Foto yang sudah dikonfirmasi: `profilePhoto.jpg` pada asset `profilePhoto` di proyek Rak Gim. Fase about menyalin berkas itu. Jangan membuat wajah baru dan jangan memakai foto contoh modul.

Halaman About statis. Tidak ada form edit. Nama dan foto selalu ada saat halaman dibuka.

## Sumber data

Restaurant API Dicoding. Kontrak yang dipakai aplikasi ada di [api-restaurant.md](api-restaurant.md).

- Daftar: `GET https://restaurant-api.dicoding.dev/list`
- Detail: `GET https://restaurant-api.dicoding.dev/detail/{id}`
- Cari: `GET https://restaurant-api.dicoding.dev/search?q={kata}`
- Gambar daftar: `https://restaurant-api.dicoding.dev/images/medium/{pictureId}`
- Gambar detail: `https://restaurant-api.dicoding.dev/images/large/{pictureId}`

Tidak ada API key. `id` restoran bertipe `String`.

## Arsitektur

Tiga layer. Ketergantungan mengarah ke dalam.

- Presentation memakai use case. View menerima presenter dari luar.
- Domain berisi model, protocol repository, dan interactor. Domain tidak mengimpor SwiftUI, Alamofire, Realm, response, atau entity.
- Data berisi response, entity, mapper, remote data source, locale data source, dan repository.

Mapper di Data mengubah response dan entity menjadi model domain. Presentation hanya melihat `Restaurant` dan `RestaurantDetail`.

## Dependency injection

Swinject didaftarkan di `MejaKota/Core/DI/AppContainer.swift`. Pemanggilan terjadi di `MejaKotaApp`, sebelum view dibuat.

- View tidak membuat presenter.
- Presenter tidak membuat use case.
- Use case tidak membuat repository.
- Tidak ada pemanggilan `AppContainer` di dalam `body`, `onAppear`, atau fungsi muat data.

`DetailPresenter` butuh `id`. Yang disuntikkan ke `HomeView` dan `FavoriteView` adalah closure `(String) -> DetailPresenter`. Closure itu dibuat di composition root dan memanggil `resolve` dengan argumen.

## Reactive

Combine dipakai sejak data source. Remote dan locale mengembalikan `AnyPublisher`. Repository dan use case meneruskan publisher. Presenter memakai `sink`, `receive(on: DispatchQueue.main)`, dan `Set<AnyCancellable>`.

Pencarian memakai `PassthroughSubject` di presenter. Kata baru menunggu 400 ms. Permintaan lama dibatalkan. Kata kosong memuat daftar awal. Hasil kosong adalah keadaan kosong, bukan kegagalan jaringan.

## Favorit

Realm menyimpan salinan yang cukup untuk menggambar baris: `id`, `name`, `city`, `rating`, `imageURL`, `addedAt`. `id` unik. Object Realm tidak keluar dari `LocaleDataSource`. Yang dikirim publisher adalah struct biasa, lalu repository memetakannya ke `Restaurant`.

Tombol hati ada di detail. Hati terisi berarti sudah favorit. Menekan lagi menghapus. Daftar kosong menampilkan "Belum ada restoran favorit." Baris favorit bisa dihapus dengan geser.

## Yang dipakai untuk nilai tambahan

- Alamofire di `RemoteDataSource`
- Realm di `LocaleDataSource`
- Swinject di composition root
- SwiftLint sebagai Run Script. Bila alat itu tidak ada di mesin, skrip menulis peringatan dan build tetap jalan
- XCTest pada use case domain, dengan repository palsu
- Pencarian reaktif di Beranda

## Yang tidak dikerjakan

- Menyalin sumber Rak Gim atau TheMealsApp
- Memakai response atau entity di Domain dan Presentation
- Membuat dependency di dalam kelas yang memakainya
- Mengambil data jaringan atau database dengan callback atau `async/await` di data source
- Menaruh deskripsi, alamat, menu, atau ulasan di baris daftar
- Mengarang daftar restoran saat jaringan gagal
- Memasukkan `plan/` atau `.cursor/` ke dalam zip

## Catatan untuk reviewer

Tempel teks ini di kolom Catatan.

Meja Kota adalah katalog restoran. Daftar, pencarian, dan detail diambil dari Restaurant API Dicoding. Daftar memakai GET /list. Pencarian memakai GET /search?q= pada tab Beranda. Detail memakai GET /detail/{id}, dan yang dikirim dari daftar hanya id. Baris menampilkan nama, gambar, kota, dan peringkat. Detail menambah deskripsi, alamat, kategori, makanan, minuman, dan ulasan. Field yang bisa kosong dibuat optional. Gambar dirakit dari pictureId ke images/medium pada daftar dan images/large pada detail. Pencarian memakai Combine: kata yang diketik masuk ke PassthroughSubject, menunggu 400 milidetik, lalu permintaan sebelumnya dibatalkan. Hasil kosong menampilkan kalimat kosong, bukan error. Tujuannya agar katalog bisa menemukan restoran tertentu, bukan hanya menampilkan satu halaman default. Favorit disimpan di Realm lewat LocaleDataSource. Tombol hati di detail menambah dan menghapus. Id restoran unik. Daftar favorit ada di tab sendiri, menampilkan nama, gambar, kota, dan peringkat. Kosong menampilkan "Belum ada restoran favorit." Menekan baris membuka detail yang sama. Tujuannya agar restoran yang ingin dibuka lagi tidak perlu dicari ulang. About menampilkan nama Chairul Amri dan foto asli. Dependency injection memakai Swinject di AppContainer, sebelum view dibuat. Presenter menerima use case dari luar. Use case menerima repository dari luar. Jaringan memakai Alamofire dan database memakai Realm. Keduanya mengembalikan AnyPublisher sejak data source. Model response dan entity dipetakan ke model domain di repository. Use case domain diuji dengan XCTest dan repository palsu. SwiftLint berjalan sebagai Run Script saat build. Wireframe lo-fi ada di folder Wireframe.
