# Fase 4 — Domain

Tujuan: business model dan use case ada tanpa jaringan.

Baca [api-restaurant.md](../api-restaurant.md) untuk bentuk `Restaurant` dan `RestaurantDetail`.

## Berkas

```text
MejaKota/Core/Domain/Model/Restaurant.swift
MejaKota/Core/Domain/Model/RestaurantDetail.swift
MejaKota/Core/Domain/Repository/RestaurantRepositoryProtocol.swift
MejaKota/Core/Domain/UseCase/HomeInteractor.swift
MejaKota/Core/Domain/UseCase/SearchInteractor.swift
MejaKota/Core/Domain/UseCase/DetailInteractor.swift
MejaKota/Core/Domain/UseCase/FavoriteInteractor.swift
```

`RestaurantReview` boleh tinggal di `RestaurantDetail.swift` bila hanya dipakai di sana.

## Protocol

```swift
protocol RestaurantRepositoryProtocol {
    func getRestaurants() -> AnyPublisher<[Restaurant], Error>
    func searchRestaurants(query: String) -> AnyPublisher<[Restaurant], Error>
    func getRestaurant(id: String) -> AnyPublisher<RestaurantDetail, Error>
    func getFavorites() -> AnyPublisher<[Restaurant], Error>
    func isFavorite(id: String) -> AnyPublisher<Bool, Error>
    func addFavorite(_ restaurant: Restaurant) -> AnyPublisher<Void, Error>
    func removeFavorite(id: String) -> AnyPublisher<Void, Error>
}
```

Import yang diizinkan di berkas domain: `Foundation` dan `Combine`.

## Use case

Tiap use case punya protocol dan kelas interactor. Interactor menerima repository lewat initializer.

- `HomeUseCase.getRestaurants()` meneruskan repository.
- `SearchUseCase.search(query:)` memotong spasi, lalu memanggil repository. Query kosong mengembalikan daftar kosong lewat `Just([]).setFailureType(to: Error.self)`.
- `DetailUseCase.getRestaurant(id:)` meneruskan `id` apa adanya.
- `FavoriteUseCase` meneruskan baca, cek, tambah, dan hapus.

Kelas konkret repository belum diisi. Domain tidak membuat `RestaurantRepository()`.

## Selesai bila

Target aplikasi build. Pencarian import di folder `Core/Domain` tidak menemukan SwiftUI, Alamofire, Realm, atau nama response.

## Belum dikerjakan

Tes, response, data source, dan layar.

## Status pengerjaan

Selesai. Model, protocol repository, dan empat use case ada di Core/Domain. Target aplikasi build. Folder itu tidak mengimpor SwiftUI, Alamofire, Realm, atau response.
