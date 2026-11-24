# Fase 8 — Halaman detail

Tujuan: menekan satu baris membuka detail yang lebih lengkap. Yang dikirim hanya `id`.

## Berkas

```text
MejaKota/Module/Detail/Presenter/DetailPresenter.swift
MejaKota/Module/Detail/View/DetailView.swift
MejaKota/Module/Home/View/HomeView.swift
MejaKota/Core/DI/AppContainer.swift
```

## Presenter

`DetailPresenter` menerima `id`, `DetailUseCase`, dan nanti `FavoriteUseCase`. Pada fase ini favorite use case boleh belum dipakai. State memakai `ViewState<RestaurantDetail>`.

`load()` meminta `getRestaurant(id:)`, menerima di main thread, dan menyimpan cancellable.

## Injection

`AppContainer` meregistrasikan `DetailUseCase` dan `DetailPresenter` dengan argumen `String`.

`MejaKotaApp` membuat closure:

```swift
let makeDetailPresenter: (String) -> DetailPresenter = { id in
    container.resolve(DetailPresenter.self, argument: id)!
}
```

Closure itu dikirim ke `HomeView`. `HomeView` tidak memanggil `AppContainer` dan tidak membuat `DetailInteractor`.

Navigation:

```swift
.navigationDestination(for: String.self) { id in
    DetailView(presenter: makeDetailPresenter(id))
}
```

`Restaurant` harus `Hashable` supaya `NavigationLink(value:)` bisa memakai `id`, atau link mengirim `restaurant.id` sebagai `String`.

## DetailView

Layar bisa digulir. Tampilkan:

- gambar large, tinggi dibatasi, isi dipotong
- nama, kota, dan peringkat
- deskripsi, atau "Deskripsi belum tersedia."
- alamat, atau "Alamat belum tersedia."
- kategori yang digabung koma, atau "Kategori belum tersedia."
- daftar makanan
- daftar minuman
- daftar ulasan: nama, tanggal, dan isi

Saat memuat: `ProgressView` dan "Memuat detail...". Saat gagal: pesan dan tombol "Coba Lagi".

Teks tidak bertumpuk di atas foto. Foto tidak menjadi tombol kembali.

## Selesai bila

Dari daftar iPhone 16, baris Melting Pot membuka detail `rqdv5juczeskfw1e867`. Layar memuat deskripsi, alamat, kategori, makanan, minuman, dan ulasan. Tes domain masih lulus.

## Belum dikerjakan

Tombol hati, tab favorit, about, dan pencarian.

## Status pengerjaan

Selesai. Di simulator, baris Melting Pot membuka detail. Alamatnya Jln. Pandeglang no 19, kategori Italia dan Modern, makanan termasuk Paket rosemary, minuman termasuk Es krim, dan ulasan Ahmad tanggal 13 November 2019. Tes domain tetap lulus.
