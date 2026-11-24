# Fase 2 — Wireframe

Tujuan: lo-fi lima layar ada sebelum kode tampilan ditulis.

Gambar berupa kotak, garis, dan label. Bukan tangkapan layar aplikasi, bukan storyboard, dan bukan mockup berwarna yang meniru aplikasi jadi.

## Berkas

Simpan di `Wireframe/`, sejajar dengan `MejaKota.xcodeproj`.

- `utama.png`
- `detail.png`
- `favorit.png`
- `favorit-kosong.png`
- `about.png`

## Isi tiap gambar

`utama.png`

- Judul Meja Kota
- Kolom cari dengan prompt "Cari restoran"
- Tiga baris. Tiap baris punya kotak gambar, nama, kota, dan bintang beserta angka
- Tab bar: Beranda, Favorit, Tentang
- Satu sudut gambar boleh memuat label "Memuat restoran..." dan "Coba Lagi" sebagai keadaan layar yang sama, berupa teks, bukan tangkapan layar

`detail.png`

- Gambar lebar di atas
- Nama, kota, dan peringkat
- Tombol hati di sisi judul
- Blok deskripsi, alamat, kategori, makanan, minuman, dan ulasan
- Tombol kembali sistem

`favorit.png`

- Tab Favorit terpilih
- Baris yang sama dengan Beranda
- Gestur hapus digambar sebagai label "Geser untuk hapus"

`favorit-kosong.png`

- Tab Favorit terpilih
- Kalimat "Belum ada restoran favorit."

`about.png`

- Foto berupa kotak berlabel "Foto asli"
- Nama "Chairul Amri"
- Judul Tentang
- Tanpa form edit

## Selesai bila

Lima PNG ada, bisa dibuka, dan isinya mengikuti [keputusan.md](../keputusan.md). Belum ada layar SwiftUI selain hello dari fase 1.

## Belum dikerjakan

Package, domain, dan seluruh layar fitur.

## Status pengerjaan

Selesai. Lima PNG di `Wireframe/` bisa dibuka dan mengikuti keputusan: Beranda memuat kolom cari, baris, dan tab; detail, favorit, favorit kosong, serta about ikut. Layar SwiftUI masih hello.
