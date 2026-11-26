# Fase 6 — Data remote

Tujuan: nama restoran dari API sampai ke layar lewat layer yang benar.

Baca [api-restaurant.md](../api-restaurant.md). Layar ini masih sementara. Baris lengkap ada di fase 7.

## Berkas

```text
MejaKota/Core/Data/Remote/Response/RestaurantResponse.swift
MejaKota/Core/Data/Remote/Response/RestaurantDetailResponse.swift
MejaKota/Core/Data/Remote/RemoteDataSource.swift
MejaKota/Core/Utils/Mapper/RestaurantMapper.swift
MejaKota/Core/Data/Repository/RestaurantRepository.swift
MejaKota/Module/Home/Presenter/HomePresenter.swift
MejaKota/Module/Home/View/HomeView.swift
MejaKota/Core/DI/AppContainer.swift
```

## Response

`RestaurantResponse` memuat field daftar. `id` bertipe `String`. Field lain optional.

`RestaurantsResponse` memuat `error`, `message`, `count`, dan `restaurants`.

`RestaurantSearchResponse` memuat `error`, `founded`, dan `restaurants`.

`RestaurantDetailResponse` memuat bungkus `restaurant` plus field detail di [api-restaurant.md](../api-restaurant.md).

## RemoteDataSource

Metode mengembalikan `AnyPublisher`. Permintaan memakai publisher Combine Alamofire lewat `publishDecodable`, lalu `eraseToAnyPublisher()`. Membatalkan subscription ikut membatalkan request.

- `getRestaurants()` meminta `/list`
- `searchRestaurants(query:)` meminta `/search` dengan query `q`
- `getRestaurant(id:)` meminta `/detail/{id}`

`error == true`, HTTP di luar 2xx, dan decode gagal menjadi `Error`. Jangan mengembalikan array kosong untuk menutupi kegagalan.

## Mapper dan repository

`RestaurantMapper.mapResponsesToDomains` mengubah `[RestaurantResponse]` menjadi `[Restaurant]`. URL gambar memakai host `images/medium`.

`mapDetailResponseToDomain` memakai host `images/large`.

`RestaurantRepository` menerima remote lewat initializer. Tiga metode jaringan memanggil remote, lalu mapper. Empat metode favorit mengembalikan `Fail` dengan error "Favorit belum tersedia." sampai fase 9.

## Presenter sementara

`HomePresenter` adalah `ObservableObject`. Ia menerima `HomeUseCase` lewat initializer, menyimpan `Set<AnyCancellable>`, dan punya `@Published` daftar nama plus pesan error.

`load()` men-subscribe use case dengan `receive(on: DispatchQueue.main)`.

`HomeView` menerima presenter dari luar dan memanggil `presenter.load()` dari `.task`. View menampilkan nama dalam `List`, atau pesan gagal. View tidak mengimpor Alamofire.

## Injection

`AppContainer` meregistrasikan `RemoteDataSource`, `RestaurantRepositoryProtocol`, `HomeUseCase`, dan `HomePresenter`. `MejaKotaApp` mengambil `HomePresenter` dari container, lalu membuat `HomeView(presenter:)`.

## Selesai bila

Simulator menampilkan nama restoran dari `GET /list`. Mematikan jaringan atau URL yang gagal menampilkan kalimat Indonesia, dan aplikasi tetap terbuka. Tes fase 5 masih lulus.

## Belum dikerjakan

Gambar, kota, peringkat, detail, Realm, about, dan pencarian.

## Status pengerjaan

Selesai. Simulator iPhone 16 menampilkan nama dari GET /list, termasuk Melting Pot. URL yang gagal menampilkan "Restoran gagal dimuat. Periksa koneksi, lalu coba lagi." dan aplikasi tetap terbuka. Tes fase 5 masih lulus.
