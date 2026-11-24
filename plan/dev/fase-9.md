# Fase 9 — Database favorit

Tujuan: Realm menambah, membaca, dan menghapus favorit lewat publisher. Layar belum berubah.

## Berkas

```text
MejaKota/Core/Data/Locale/Entity/FavoriteRestaurantObject.swift
MejaKota/Core/Data/Locale/LocaleDataSource.swift
MejaKota/Core/Data/Repository/RestaurantRepository.swift
MejaKota/Core/DI/AppContainer.swift
```

## Object Realm

`FavoriteRestaurantObject` adalah `Object`. Field:

| Properti | Tipe | Catatan |
|---|---|---|
| `id` | `String` | Primary key |
| `name` | `String` | |
| `city` | `String` | Kosong bila kota tidak ada |
| `rating` | `Double?` | Realm menyimpan optional lewat tipe yang didukung versi terpasang |
| `imageURL` | `String` | URL medium yang sudah jadi |
| `addedAt` | `Date` | Urutan daftar, terbaru di atas |

Struct salinan `FavoriteRestaurantRecord` tinggal di layer Data. Object hidup tidak menjadi nilai publisher.

## LocaleDataSource

Menerima konfigurasi Realm lewat initializer. `AppContainer` yang membuat `Realm.Configuration` dan menyuntikkannya.

Semua metode mengembalikan `AnyPublisher` dan dikerjakan di queue Realm yang sama:

- `getFavorites()` mengirim `[FavoriteRestaurantRecord]`, urut `addedAt` menurun
- `isFavorite(id:)` mengirim `Bool`
- `addFavorite` menulis record. Id yang sama tidak membuat baris kedua
- `removeFavorite(id:)` menghapus bila ada

Salin field ke struct sebelum `promise` sukses. Jangan mengirim `FavoriteRestaurantObject` ke repository.

## Repository

Ganti `Fail` pada metode favorit. Repository memetakan `FavoriteRestaurantRecord` ke `Restaurant` dengan `URL(string:)`.

`addFavorite` menerima `Restaurant` domain, lalu diubah menjadi record di repository sebelum masuk ke locale.

## Injection

Daftarkan `LocaleDataSource` dan perbarui factory repository agar menerima remote serta locale.

## Selesai bila

Satu tes di `MejaKotaTests`, atau satu pemanggilan terisolasi, membuktikan tambah, baca, dan hapus pada Realm lokal. Halaman utama tetap menampilkan daftar API. Tes domain fase 5 tetap lulus.

Tes Realm memakai konfigurasi in-memory. Tes itu boleh mengimpor RealmSwift. Tes domain yang lama tetap tidak mengimpor Realm.

## Belum dikerjakan

Tab favorit dan tombol hati.

## Status pengerjaan

Selesai. FavoriteLocaleTests menambah Melting Pot dan Kafe Kita, membaca urutan terbaru di atas, lalu menghapus Melting Pot tanpa membuat baris kedua untuk id yang sama. Tes domain tetap lulus. Simulator iPhone 16 tetap menampilkan daftar dari GET /list.
