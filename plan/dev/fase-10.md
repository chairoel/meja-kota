# Fase 10 — Tab dan daftar favorit

Tujuan: tiga tab. Tab Favorit menampilkan list dari Realm atau kalimat kosong.

## Berkas

```text
MejaKota/App/ContentView.swift
MejaKota/Module/Favorite/Presenter/FavoritePresenter.swift
MejaKota/Module/Favorite/View/FavoriteView.swift
MejaKota/App/MejaKotaApp.swift
MejaKota/Core/DI/AppContainer.swift
```

## Tab

`ContentView` menerima `HomePresenter`, `FavoritePresenter`, dan closure detail dari `MejaKotaApp`.

```swift
TabView {
    HomeView(...)
        .tabItem { Label("Beranda", systemImage: "house") }
    FavoriteView(...)
        .tabItem { Label("Favorit", systemImage: "heart") }
    AboutPlaceholder()
        .tabItem { Label("Tentang", systemImage: "person") }
}
```

Placeholder Tentang pada fase ini hanya teks "Tentang". Isi biodata dipasang pada fase 12. Tiap tab punya `NavigationStack` sendiri.

## FavoritePresenter

Menerima `FavoriteUseCase` lewat initializer. `load()` mengisi `ViewState<[Restaurant]>`.

`FavoriteView` memakai `RestaurantRow`. Daftar kosong menampilkan "Belum ada restoran favorit." Saat gagal, tampilkan pesan dan "Coba Lagi".

Menekan baris mengirim `id` ke closure yang sama dengan Beranda.

Geser untuk hapus boleh dipasang sekarang bila `removeFavorite` sudah ada. Bila belum dihubungkan ke gesture, fase 11 yang mewajibkan hapus dari daftar.

## Selesai bila

iPhone 16 menampilkan tiga tab. Tab Favorit menampilkan "Belum ada restoran favorit." karena belum ada tombol hati. Beranda dan detail tetap berjalan.

## Belum dikerjakan

Tombol hati, about yang sesungguhnya, dan pencarian.

## Status pengerjaan

Selesai. iPhone 16 menampilkan tab Beranda, Favorit, dan Tentang. Tab Favorit menampilkan judul Favorit dan kalimat "Belum ada restoran favorit." Beranda tetap daftar dari GET /list, dan detail Melting Pot tetap terbuka dari baris.
