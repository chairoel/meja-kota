# Fase 1 — Package Core lokal

Tujuan: model domain dan protocol generik pindah ke package Core. Layar Meja Kota tidak berubah.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Clean Architecture di dalam modul dan Package Core.

Protocol di fase ini mengikuti bentuk di catatan itu: `UseCase`, `Repository`, `Interactor`, dan `Mapper`, dengan `Request` serta `Response`. `GetListPresenter` dari studi kasus The Meals tidak disalin. Presenter Meja Kota tetap di modul fitur pada fase berikutnya.

Hapus `.h` dan `.docc` bawaan package. Core tidak mengimpor Alamofire, Realm, atau SwiftUI.

Package ini lokal. Publikasi ke GitHub ada di fase 10.

## Package

Buat `Packages/Core` sejajar dengan `MejaKota.xcodeproj`. Platform package iOS 18. Produknya bernama `Core`.

Pindahkan ke Core dan jadikan `public`:

- `Restaurant`
- `RestaurantDetail`, termasuk tipe ulasan yang sekarang tinggal di berkas yang sama

Tambahkan protocol generik di Core. Import yang diizinkan: `Foundation` dan `Combine`.

```swift
public protocol UseCase {
    associatedtype Request
    associatedtype Response

    func execute(request: Request?) -> AnyPublisher<Response, Error>
}

public protocol Repository {
    associatedtype Request
    associatedtype Response

    func execute(request: Request?) -> AnyPublisher<Response, Error>
}

public protocol Mapper {
    associatedtype Response
    associatedtype Entity
    associatedtype Domain

    func transformResponseToEntity(response: Response) -> Entity
    func transformEntityToDomain(entity: Entity) -> Domain
}

public struct Interactor<Request, Response, R: Repository>: UseCase
where R.Request == Request, R.Response == Response {
    private let repository: R

    public init(repository: R) {
        self.repository = repository
    }

    public func execute(request: Request?) -> AnyPublisher<Response, Error> {
        repository.execute(request: request)
    }
}
```

`HomeInteractor`, `SearchInteractor`, `DetailInteractor`, dan `FavoriteInteractor` tetap ada di aplikasi pada fase ini. Masing-masing menambahkan conformance ke `UseCase` tanpa menghapus method yang sudah dipanggil presenter. `Request` boleh `Void` bila use case tidak butuh masukan.

Target aplikasi dan `MejaKotaTests` mengimpor `Core`. Hapus salinan model dari `MejaKota/Core/Domain/Model` setelah semua pemakai memakai tipe Core.

## Yang tidak berubah

- URL API, Realm, Swinject, dan tampilan.
- Method presenter yang sudah ada.
- Deployment target 18.0 dan bundle id `com.chairulamri.MejaKota`.

## Cek

1. Bangun skema `MejaKota` untuk simulator iPhone 16.
2. Jalankan `MejaKotaTests`.
3. Buka daftar, detail, favorit, cari, dan tentang.

## Selesai bila

Aplikasi di iPhone 16 masih menampilkan daftar dari API. Tes domain lulus. Core tidak mengimpor Alamofire, Realm, atau SwiftUI. Model `Restaurant` hanya ada di package Core.

## Belum dikerjakan

Modul Home, Detail, Favorite, dan Common. CI. Publikasi Core.

## Status pengerjaan

Selesai. Package Core lokal dipakai aplikasi dan tes. Daftar dari API tetap tampil di iPhone 16, detail Melting Pot terbuka, dan tes MejaKotaTests lulus.
