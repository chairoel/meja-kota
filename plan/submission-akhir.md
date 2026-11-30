# Submission akhir

Kelas: Menjadi iOS Developer Expert, submission akhir capstone. Penilaian reviewer memakai bintang 1–5, dan bintang hanya ada bila submission lulus.

Berkas ini memuat ketentuan dari lima tab instruksi: Pengantar, Kriteria, Penilaian, Tips dan Trik, dan Lainnya. Kriteria submission awal tetap di [kriteria.md](kriteria.md). Tema, API, nama, dan arsitektur yang sudah berjalan tetap di [keputusan.md](keputusan.md).

## Yang tetap dari submission awal

Aplikasi yang dikirim adalah Meja Kota. Daftar, pencarian, dan detail tetap dari Restaurant API. Favorit tetap di Realm. About tetap menampilkan Chairul Amri dan foto `profilePhoto`.

Yang wajib dipertahankan:

- Halaman utama, detail, favorit, dan about saling terhubung.
- List dinamis. Tiap baris menampilkan nama, gambar, kota, dan peringkat. Yang dikirim ke detail hanya `id`.
- Detail menambah deskripsi, alamat, kategori, makanan, minuman, dan ulasan.
- Favorit berupa list. Menekan baris membuka detail.
- Data daftar dan detail dari network. Data favorit dari database.
- Clean Architecture: Presentation, Domain, dan Data. Domain tidak mengakses Presentation atau Data. Presentation tidak mengakses data source, response, atau entity.
- Model domain terpisah dari response dan entity. Mapping di repository.
- Dependency injection untuk semua fungsionalitas, disuntikkan dari luar sebelum UI dan muat data berjalan.
- Reactive programming sejak pengambilan data network dan database. Pada aplikasi ini itu Combine.
- Fitur tambahan submission awal tetap ada, termasuk pencarian di Beranda.
- Saran reviewer pada submission awal diterapkan.
- Proyek Xcode karya sendiri, berhasil di-build, dan tidak force close. Proyek contoh kelas dan Rak Gim tidak menjadi starter.

## Wajib, kalau gagal bisa ditolak

- Continuous Integration terpasang. Alatnya bebas: CircleCI, GitHub Actions, Travis CI, atau Codemagic. Proses terakhir pada commit yang dikirim berstatus lulus. Unit test tidak diwajibkan untuk butir ini. Yang diwajibkan adalah build atau debugging pada commit terakhir lulus.
- Tautan proyek CI ditulis di kolom Catatan.
- Modularization dipakai. Tiap fitur punya modul framework sendiri. Contoh fitur di kelas: pencarian, favorit, atau pengambilan data tertentu. Modul Core memakai Clean Architecture.
- Satu modul dipublikasikan ke GitHub, GitLab, atau Bitbucket lewat CocoaPods, Carthage, atau Swift Package Manager. Tautan repository modul ditulis di kolom Catatan.
- Proyek memakai modul yang sudah dipublikasikan itu. Salinan lokal modul yang sama dihapus.
- Rancangan lo-fi, mockup, atau wireframe dilampirkan dan bisa dibuka. Bila fitur baru ditambah, rancangan ikut berubah dan sesuai fitur itu. Bila tidak ada fitur baru, rancangan submission awal dikirim kembali. Tangkapan layar aplikasi jadi atau storyboard Xcode tidak diterima sebagai rancangan.

Meja Kota sudah memakai Swift Package Manager untuk Alamofire, RealmSwift, dan Swinject. Kelas meminta satu dependency manager untuk seluruh proyek. Publikasi modul pada submission ini mengikuti Swift Package Manager.

Urutan pengerjaan dan pembagian modul ada di [dev-2/README.md](dev-2/README.md). About statis tetap di aplikasi utama. Pencarian tetap di modul Home karena kolomnya ada di Beranda.

## Kolom Catatan

Saat mengirim, kolom Catatan memuat:

- Tautan CI yang bisa dibuka reviewer. Untuk Codemagic, tautan build tidak publik. Lampirkan tautan repository GitHub dan tangkapan layar build yang lulus.
- Tautan repository modul yang dipublikasikan.
- Deskripsi dan tujuan fitur tambahan, termasuk pencarian yang sudah ada.
- Saran penilaian mana yang dikerjakan.
- Catatan perubahan rancangan, bila wireframe berubah.

Badge status CI pada README repository utama memudahkan pengecekan. Badge itu tidak menggantikan tautan di kolom Catatan.

## Saran untuk nilai lebih tinggi

Kerjakan setelah butir wajib lulus. Yang dikerjakan ditulis di kolom Catatan.

- Tampilan mengikuti Human Interface Guidelines: jarak, ukuran, margin, dan padding sesuai. Warna sesuai tema. Tidak ada komponen yang bertumpuk. Ada indikator loading saat data dimuat. Komponen dipakai sesuai fungsinya. Gambar restoran bukan tombol navigasi.
- Ada fitur tambahan, dengan deskripsi dan tujuannya di Catatan.
- Modularization memakai generic protocol.
- Localization ada di modul Common.
- Business logic diuji dengan XCTest, atau dengan Nimble dan Quick, lewat pendekatan TDD.
- CI memuat analisis tambahan: code coverage, code style, atau vulnerability. Codecov boleh dipakai untuk coverage.
- Linter terpasang, misalnya SwiftLint. Aturan yang dimatikan sedikit. Warning yang tersisa diperbaiki. `swiftlint --fix` boleh merapikan sebagian warning.
- Ada gambar hubungan antara modul dan aplikasi utama.

| Bintang | Syarat |
| --- | --- |
| 1 | Semua ketentuan terpenuhi, tetapi kode masih perlu banyak perbaikan, atau terindikasi plagiat. |
| 2 | Semua ketentuan terpenuhi, tetapi kode atau tampilan masih kurang. |
| 3 | Semua ketentuan wajib terpenuhi, tanpa saran di atas. |
| 4 | Semua ketentuan terpenuhi, kode bersih, dan minimal dua saran. |
| 5 | Semua ketentuan terpenuhi, kode bersih, dan minimal lima saran. |

Pada aplikasi submission awal, empat saran sudah punya bentuknya: tampilan, fitur pencarian, XCTest pada use case domain, dan SwiftLint. Empat saran belum ada: generic protocol, localization di Common, analisis tambahan pada CI, dan gambar hubungan modul. Bintang 5 butuh lima saran sekaligus, plus CI dan modularization yang lulus.

## Cara mengerjakan yang disebut di tips

- CI gagal bila versi iOS atau nama iPhone di konfigurasi tidak ada pada image, nama project atau scheme tidak sama, atau folder `xcshareddata` tidak ada di GitHub. Scheme yang dipakai CI di-share, lalu di-commit dan di-push.
- Aplikasi yang jalan di mesin sendiri tetap ditolak bila status CI terakhir gagal.
- Generic protocol dan localization di Common menaikkan nilai. Keduanya tidak menggantikan syarat wajib satu modul per fitur dan satu modul yang dipublikasikan.
- Referensi bentuk modularization lengkap ada pada branch `008-menerapkan-modularization-untuk-semua-fitur` di proyek contoh kelas. Sumber itu tidak disalin menjadi starter Meja Kota.
- Berkas `.h` dan `.docc` bawaan pembuatan modul boleh dihapus.
- SwiftLint yang banyak aturannya dimatikan tidak dihitung sebagai saran yang berarti.
- Rancangan boleh diperbarui dengan mengacu pada pola aplikasi yang sudah ada. Perubahan itu dijelaskan di Catatan.

## Ditolak bila

- Salah satu kriteria wajib tidak terpenuhi.
- API atau database tidak dipakai.
- Continuous Integration terakhir gagal.
- Rancangan lo-fi, mockup, atau wireframe tidak dilampirkan, atau berkasnya tidak bisa dibuka.
- Proyek tidak berhasil di-build, atau aplikasi force close.
- Yang dikirim bukan proyek Xcode.
- Zip berisi zip lain.
- Proyek bukan karya sendiri, atau proyek orang lain dipakai sebagai starter.

## Berkas yang dikirim

Satu arsip zip. Di dalamnya satu folder proyek. Folder itu berisi proyek Xcode dan rancangan lo-fi, mockup, atau wireframe. Keduanya wajib. Zip tidak berisi zip lain.

Untuk Meja Kota, isi yang ikut tetap mengikuti submission awal, ditambah berkas modul dan konfigurasi CI yang memang bagian proyek:

- `MejaKota.xcodeproj`
- sumber aplikasi dan modul yang dipakai proyek
- `MejaKotaTests/`
- `Wireframe/`
- `.swiftlint.yml`

`plan/` dan `.cursor/` tidak ikut. `xcuserdata/` tidak ikut. Bila suatu saat CocoaPods dipakai dan zip lebih dari 25 MB, folder `Pods` hasil generate dihapus dari arsip.

## Proses review

- Review paling lama tiga hari kerja, di luar Sabtu, Minggu, dan hari libur nasional.
- Mengirim ulang berkali-kali memperlama antrean.
- Hasil review masuk lewat email. Statusnya juga ada di halaman submission Dicoding.

## Cek terakhir sebelum arsip

- Empat halaman, pencarian, Restaurant API, dan Realm masih berjalan seperti [kriteria.md](kriteria.md).
- Commit terakhir yang dikirim punya CI berstatus lulus, dan tautannya tertulis di Catatan.
- Tiap fitur yang dipecah punya modul. Core memakai Clean Architecture.
- Satu modul diambil dari repository Git, bukan dari salinan lokal. Tautan repository itu tertulis di Catatan.
- Wireframe bisa dibuka dan sesuai fitur yang ada pada aplikasi yang dikirim.
- Proyek di-build di simulator iPhone 16, deployment target 18.0, dan tidak force close.
- Zip terbuka menjadi satu folder, berisi proyek Xcode dan `Wireframe/`, tanpa zip berlapis.
