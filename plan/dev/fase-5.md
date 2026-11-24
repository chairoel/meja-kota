# Fase 5 — Tes domain

Tujuan: use case terbukti tanpa jaringan dan tanpa Realm.

## Berkas

```text
MejaKotaTests/FakeRestaurantRepository.swift
MejaKotaTests/HomeInteractorTests.swift
MejaKotaTests/SearchInteractorTests.swift
MejaKotaTests/DetailInteractorTests.swift
MejaKotaTests/FavoriteInteractorTests.swift
```

`FakeRestaurantRepository` mengimplementasikan `RestaurantRepositoryProtocol`. Data dan error diset dari tes. Tiap pemanggilan menyimpan argumen terakhir.

Tes memakai `XCTest` dan expectation pada publisher. Import tes: `XCTest`, `Combine`, dan modul aplikasi. Jangan mengimpor Alamofire atau Realm.

## Kasus

- `HomeInteractor` mengirim dua restoran dari fake.
- `HomeInteractor` meneruskan error dari fake ke completion `.failure`.
- `DetailInteractor` meminta `id` yang sama dengan yang diberikan tes.
- `SearchInteractor` mengubah `"  kafe  "` menjadi `"kafe"` sebelum memanggil repository.
- `SearchInteractor` pada query kosong tidak memanggil repository dan mengirim array kosong.
- `FavoriteInteractor` menambah satu restoran, bacaan berikutnya berisi restoran itu, lalu hapus membuat bacaan kosong.

## Menjalankan

Destination simulator iPhone 16:

```bash
xcodebuild test -project MejaKota.xcodeproj -scheme MejaKota -destination 'platform=iOS Simulator,name=iPhone 16'
```

Sesuaikan path bila skema berada di tempat lain. Jangan memakai destination yang belum terpasang.

## Selesai bila

Enam kasus di atas lulus. Tes tidak membuka koneksi jaringan.

## Belum dikerjakan

Response API, Alamofire, dan layar daftar.

## Status pengerjaan

Selesai. Enam tes use case lulus di iPhone 16, iOS 18.3.1. Tes memakai repository palsu dan tidak membuka jaringan.
