# Kriteria submission

Kelas: Menjadi iOS Developer Expert, submission awal. Penilaian reviewer memakai bintang 1–5.

## Wajib, kalau gagal bisa ditolak

- Ada halaman utama, detail, favorit, dan about, dan semuanya saling terhubung.
- Halaman utama menampilkan restoran dalam list. Setiap item menampilkan minimal nama dan gambar. Aplikasi ini juga menampilkan kota dan peringkat.
- Menekan satu item di halaman utama membuka detail. Yang dilempar dari daftar cukup `id`.
- Halaman favorit menampilkan restoran dalam list. Setiap item menampilkan minimal nama dan gambar. Menekan item membuka detail.
- Halaman detail menampilkan informasi yang lebih lengkap daripada baris. Tambahannya: deskripsi, alamat, kategori, makanan, minuman, dan ulasan, dari endpoint detail.
- Halaman about menampilkan biodata, minimal nama dan foto asli. Keduanya terlihat tanpa mengedit halaman lebih dulu.
- Data daftar dan detail diambil dari network. Data favorit disimpan dan dibaca dari database.
- Ada gambar lo-fi, mockup, atau wireframe yang bisa dibuka, dibuat sebelum aplikasi, dan sesuai dengan fitur yang benar-benar ada. Tangkapan layar aplikasi jadi atau storyboard Xcode tidak diterima sebagai rancangan.
- Clean Architecture dengan tiga layer: Presentation, Domain, dan Data.
- Dependency rule diikuti. Domain tidak mengakses Presentation atau Data. Presentation tidak mengakses data source, response, atau entity.
- Model domain terpisah dari model response dan entity. Mapping terjadi di repository.
- Dependency injection dipakai untuk semua fungsionalitas. Objek disuntikkan dari luar kelas pemakai, sebelum UI dan fungsi muat data berjalan.
- Reactive programming memakai Combine, sejak pengambilan data network dan database.
- Proyek berhasil dibangun, tidak force close, dan berupa proyek Xcode.
- Karya sendiri. Proyek contoh kelas dan proyek Rak Gim tidak menjadi starter.
- Zip berisi satu folder. Di dalamnya ada proyek Xcode dan wireframe. Zip tidak berisi zip lain.

List harus dinamis. Isinya datang dari respons API, bukan sepuluh baris yang ditulis mati di `body`.

## Saran untuk nilai lebih tinggi

Kerjakan setelah butir wajib di atas lulus, kecuali butir yang sudah masuk urutan fase.

- Jarak, ukuran, dan hierarki mengikuti Human Interface Guidelines.
- Warna selaras dengan tema restoran.
- Tidak ada teks atau gambar yang bertumpuk.
- Ada indikator loading saat data dimuat, placeholder saat gambar belum datang, dan pesan saat gagal atau saat favorit kosong.
- Komponen dipakai sesuai fungsinya. Gambar restoran bukan tombol kembali.
- Kode bersih: tanpa komentar sisa template, tanpa import yang tidak terpakai.
- Alamofire untuk jaringan.
- Combine juga untuk pencarian.
- Swinject untuk dependency injection.
- SwiftLint. Build tetap berhasil bila alat itu belum terpasang, dengan peringatan dari Run Script.
- XCTest pada use case di layer domain.

## Berkas yang dikirim

Satu arsip zip. Di dalamnya satu folder `MejaKota/` yang berisi:

- `MejaKota.xcodeproj`
- `MejaKota/`
- `MejaKotaTests/`
- `Wireframe/`
- `.swiftlint.yml`

Zip tidak berisi zip lain. Folder `plan/` dan `.cursor/` tidak ikut. `xcuserdata/` tidak ikut.

## Cek terakhir sebelum arsip

- Empat halaman ada dan saling terhubung.
- List utama menampilkan nama, gambar, kota, dan peringkat dari Restaurant API.
- Satu restoran bisa dibuka ke detail hanya dengan `id`, dan detail memuat deskripsi, alamat, kategori, menu, serta ulasan.
- Favorit menambah, menampilkan, dan menghapus lewat Realm. Item favorit membuka detail.
- About memakai nama Chairul Amri dan foto asli yang sudah dikonfirmasi.
- Loading terlihat saat permintaan belum selesai. Kegagalan menampilkan pesan dan tombol coba lagi. Favorit kosong menampilkan kalimat.
- Pencarian memakai Combine dan tidak jatuh saat ada field null.
- Presenter, use case, dan repository menerima dependency dari luar.
- Domain tidak mengimpor Alamofire, Realm, atau SwiftUI.
- Tes domain lulus.
- Build sukses di simulator iPhone 16.
- Wireframe menggambarkan Meja Kota, termasuk pencarian, favorit, dan about.
