# Fase 11 — Tombol hati

Tujuan: pengguna menambah dan menghapus favorit dari detail, lalu melihatnya di tab Favorit.

## Berkas

```text
MejaKota/Module/Detail/Presenter/DetailPresenter.swift
MejaKota/Module/Detail/View/DetailView.swift
MejaKota/Module/Favorite/View/FavoriteView.swift
MejaKota/Core/DI/AppContainer.swift
```

## Perilaku

- Toolbar detail memakai `Button` dengan ikon `heart` atau `heart.fill`.
- `heart.fill` saat `isFavorite` true.
- Tekan saat belum favorit memanggil `addFavorite` dengan `Restaurant` yang dirakit dari detail: `id`, `name`, `city`, `rating`, dan `imageURL` medium.
- URL favorit memakai gambar medium, sama dengan baris daftar. Detail tetap menampilkan gambar large.
- Tekan saat sudah favorit memanggil `removeFavorite(id:)`.
- Id yang sama tidak tersimpan dua kali.
- Setelah simpan atau hapus, `FavoritePresenter` memuat ulang saat tab Favorit muncul, lewat `.onAppear` atau publisher yang sudah dipegang presenter.
- Geser baris di tab Favorit memanggil `removeFavorite`.

`DetailPresenter` menerima `FavoriteUseCase` dari container, bukan membuatnya sendiri.

View tidak mengimpor Realm.

## Selesai bila

Di iPhone 16, menekan hati pada Melting Pot menampilkan baris itu di tab Favorit. Menekan lagi menghapusnya. Menekan baris favorit membuka detail yang sama. Daftar kosong kembali menampilkan "Belum ada restoran favorit."

## Belum dikerjakan

About dan pencarian.

## Status pengerjaan

Selesai. Hati kosong pada detail Melting Pot menyimpan baris itu ke tab Favorit, dengan gambar medium. Hati terisi menghapusnya, lalu daftar menampilkan "Belum ada restoran favorit." Menekan baris favorit membuka detail yang sama.
