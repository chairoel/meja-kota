# Rencana pengerjaan

Satu fase satu giliran. Centang fase hanya setelah syarat "selesai bila" pada berkas fase itu terpenuhi. Keputusan di berkas ini tidak berubah.

Langkah implementasi tiap fase ada di [dev/](dev/README.md).

Rancangan lo-fi dibuat pada fase 2, sebelum halaman aplikasi ditulis. Kelas ini menolak rancangan yang berupa tangkapan layar aplikasi jadi.

## Fase 1 — Proyek bisa dijalankan

Status: selesai. Aplikasi terbuka di simulator iPhone 16 dan menampilkan "Hello, world!" tanpa crash.

Tujuan: proyek Xcode baru terbuka di simulator yang sudah terpasang.

- Pakai proyek Xcode yang sudah ada di root workspace. Jangan membuat folder proyek baru di dalamnya.
- Ubah iOS Deployment Target proyek dan target menjadi 18.0.
- Ubah bundle identifier menjadi `com.chairulamri.MejaKota`.
- Pasang Display Name "Meja Kota".
- Sertakan target tes `MejaKotaTests`.
- Hapus sisa template yang tidak dipakai.
- Jalankan di simulator iPhone 16.

Selesai bila aplikasi terbuka dan menampilkan teks hello tanpa crash.

## Fase 2 — Wireframe

Status: selesai. Lima PNG lo-fi ada di `Wireframe/` sebelum layar fitur ditulis.

Tujuan: lo-fi ada sebelum kode tampilan ditulis.

- Buat lo-fi Beranda, detail, favorit, favorit kosong, dan about.
- Beranda pada gambar sudah memuat kolom pencarian, baris restoran, dan tab bar.
- Simpan PNG di `Wireframe/`, sejajar dengan `MejaKota.xcodeproj`.
- Gambar berupa kotak, garis, dan label.

Selesai bila lima berkas PNG ada dan isinya mengikuti [keputusan.md](keputusan.md).

## Fase 3 — Package, folder, dan composition root

Status: selesai. Alamofire 5.12.2, RealmSwift 20.0.6, dan Swinject 2.10.0 ter-resolve. Aplikasi hello tetap terbuka di iPhone 16.

Tujuan: Alamofire, Realm, dan Swinject terpasang. Folder layer ada. SwiftLint terpasang sebagai Run Script. Aplikasi masih hello.

Selesai bila proyek tetap terbuka di iPhone 16 dan ketiga package selesai di-resolve.

## Fase 4 — Domain

Status: selesai. Model, protocol repository, dan empat use case ada. Target aplikasi build, dan Domain tidak mengimpor SwiftUI, Alamofire, atau Realm.

Tujuan: model, protocol repository, dan empat use case ada di Domain.

Selesai bila target aplikasi tetap build dan Domain tidak mengimpor SwiftUI, Alamofire, atau Realm.

## Fase 5 — Tes domain

Status: selesai. Enam tes use case lulus dengan repository palsu, tanpa jaringan.

Tujuan: XCTest pada use case memakai repository palsu.

Selesai bila tes daftar, gagal, detail, cari, dan favorit lulus.

## Fase 6 — Data remote

Status: selesai. Nama restoran dari GET /list tampil di simulator. Kegagalan URL menampilkan kalimat Indonesia, dan tes fase 5 tetap lulus.

Tujuan: daftar restoran dari API sampai ke presenter lewat response, mapper, remote data source, repository, dan use case.

Selesai bila simulator menampilkan nama restoran dari `GET /list`. URL yang gagal menampilkan kalimat Indonesia, dan aplikasi tetap terbuka.

## Fase 7 — Halaman utama

Status: selesai. Simulator iPhone 16 menampilkan baris dari GET /list dengan gambar, nama, kota, dan peringkat. Keadaan memuat dan gagal juga terlihat.

Tujuan: memenuhi syarat list.

Selesai bila simulator menampilkan baris dengan gambar, nama, kota, dan peringkat, plus keadaan memuat dan gagal.

## Fase 8 — Halaman detail

Status: selesai. Dari daftar, baris Melting Pot membuka detail dengan deskripsi, alamat, kategori, makanan, minuman, dan ulasan. Tes domain tetap lulus.

Tujuan: menekan satu baris membuka detail yang lebih lengkap, hanya dengan `id`.

Selesai bila restoran dari daftar bisa dibuka dan field tambahan terbaca.

## Fase 9 — Database favorit

Status: selesai. Tes in-memory membuktikan tambah, baca, dan hapus favorit. Halaman utama tetap menampilkan daftar API, dan tes domain tetap lulus.

Tujuan: Realm menambah, membaca, dan menghapus favorit lewat `LocaleDataSource` dan publisher. Belum ada tombol di layar.

Selesai bila tes atau panggilan repository membuktikan simpan, baca, dan hapus tanpa mengubah halaman utama.

## Fase 10 — Tab dan daftar favorit

Status: selesai. iPhone 16 menampilkan tiga tab. Tab Favorit menampilkan "Belum ada restoran favorit." Beranda tetap daftar API, dan detail tetap terbuka dari id.

Tujuan: tiga tab, dan tab Favorit menampilkan list atau keadaan kosong.

Selesai bila tab Favorit menampilkan "Belum ada restoran favorit." dan strukturnya siap menerima baris.

## Fase 11 — Tombol hati

Status: selesai. Hati pada Melting Pot menambah baris di tab Favorit, menekan lagi menghapusnya, dan baris favorit membuka detail yang sama.

Tujuan: detail menambah dan menghapus favorit, dan tab Favorit mengikuti.

Selesai bila menekan hati menyimpan baris, menekan lagi menghapus, dan menekan baris favorit membuka detail.

## Fase 12 — Halaman about

Status: selesai. Tab Tentang menampilkan Chairul Amri dan foto dari asset profilePhoto.

Tujuan: memenuhi syarat biodata.

Selesai bila tab Tentang menampilkan Chairul Amri dan foto asli.

## Fase 13 — Pencarian

Status: selesai. Kata "kafe" menampilkan restoran yang cocok setelah jeda, kolom kosong mengembalikan daftar awal, dan kata yang tidak cocok menampilkan kalimat kosong.

Tujuan: menemukan restoran dari Beranda dengan Combine.

Selesai bila kata cari menampilkan restoran yang sesuai, dan mengosongkan kata cari mengembalikan daftar awal.

## Fase 14 — Poles tampilan

Status: selesai. Tab dan navigasi memakai terracotta, jarak baris 12 pt, dan alur daftar, detail, favorit, cari, serta tentang tetap berjalan di iPhone 16.

Tujuan: mendekati saran penilaian.

Selesai bila layar nyaman dibaca di iPhone 16, potret, dan alur utama, detail, favorit, about, serta cari masih bekerja.

## Fase 15 — Arsip

Status: selesai. `MejaKota-Submission.zip` di folder induk terbuka menjadi satu folder `MejaKota/` berisi proyek Xcode, tes, wireframe, dan `.swiftlint.yml`. Salinan itu berhasil di-build untuk simulator iPhone 16.

Tujuan: berkas submission lengkap.

Selesai bila zip terbuka menjadi satu folder `MejaKota/`, berisi proyek Xcode, tes, wireframe, dan `.swiftlint.yml`, tanpa zip berlapis.
