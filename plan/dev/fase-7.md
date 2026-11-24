# Fase 7 — Halaman utama

Tujuan: daftar dinamis yang menampilkan gambar, nama, kota, dan peringkat.

## Berkas

```text
MejaKota/Module/Home/View/HomeView.swift
MejaKota/Module/Home/View/RestaurantRow.swift
MejaKota/Module/Home/Presenter/HomePresenter.swift
```

## HomePresenter

State layar:

```swift
enum ViewState<Value> {
    case loading
    case loaded(Value)
    case failed(String)
}
```

`ViewState` tinggal di Presentation, misalnya `Module/Home/Presenter/ViewState.swift` bila dipakai ulang. Domain tidak mengenalnya.

`load()` mengisi `.loading`, lalu `.loaded` atau `.failed`.

## HomeView

- `NavigationStack`.
- Judul navigasi: "Meja Kota".
- `List` diisi dari `.loaded`.
- Daftar kosong menampilkan "Tidak ada restoran."
- Saat `.loading`: `ProgressView` dan teks "Memuat restoran...".
- Saat `.failed`: alasan yang tersimpan, lalu tombol "Coba Lagi" yang memanggil `load()` lagi.
- Jarak tepi konten minimal 16 pt. Jarak antar elemen yang berkaitan 8 atau 12 pt.
- Warna latar dan teks memakai warna sistem. Aksen terracotta menyusul di fase 14.
- Ukuran teks mengikuti Dynamic Type.

Baris belum membuka detail. Kolom pencarian dipasang pada fase 13. Tab bar dipasang pada fase 10.

## RestaurantRow

- `HStack` dengan `spacing: 12`.
- Gambar dari `AsyncImage` dan `imageURL`, ukuran 96×96 pt, sudut 8 pt.
- Saat gambar belum datang atau gagal, tampilkan bidang kosong yang tenang dengan ukuran yang sama.
- Di samping gambar: nama, kota, lalu ikon `star.fill` bersama rating satu desimal locale `id_ID`.
- Kota null menjadi "Kota belum tersedia". Rating null menjadi "Belum ada peringkat".
- Gabungkan elemen baris untuk VoiceOver lewat `.accessibilityElement(children: .combine)`.
- Gambar bukan tombol.

## Selesai bila

Simulator iPhone 16 menampilkan baris dari `/list`. Setiap baris punya gambar, nama, kota, dan peringkat. Saat permintaan masih berjalan, indikator dan "Memuat restoran..." terlihat. Saat permintaan gagal, alasan dan tombol "Coba Lagi" terlihat.

## Kriteria yang terpenuhi lewat fase ini

Halaman utama berupa list dinamis. Tiap item punya nama dan gambar, ditambah kota dan peringkat. Indikator muat serta pesan gagal dengan cara mencoba lagi juga sudah ada.

## Belum dikerjakan

Halaman detail, favorit, about, dan pencarian.

## Status pengerjaan

Selesai. Simulator iPhone 16 menampilkan baris dari GET /list, termasuk Melting Pot di Medan dengan gambar dan peringkat 4,2. Saat permintaan berjalan terlihat indikator dan "Memuat restoran...". Saat permintaan gagal terlihat alasan dan tombol "Coba Lagi".
