# Revisi reviewer, putaran kedua

Delapan komentar pada submission modular. [revisi-reviewer.md](revisi-reviewer.md) adalah putaran pertama dan sudah selesai. Berkas ini tidak mengubah kode sampai satu butir diminta.

Kerjakan satu butir, lalu berhenti. Butir yang belum berstatus selesai belum diubah di kode. Commit mengikuti aturan branch saat pengguna meminta commit.

## Urutan saat dikerjakan

Nomor di bawah mengikuti komentar reviewer. Urutan pengerjaan yang lebih aman:

1. Butir 8, SwiftLint. Cakupan konfigurasi, tanpa perubahan perilaku.
2. Butir 6, spasi pada kata kunci. Butir 5 menyentuh fungsi yang sama.
3. Butir 4, gagal favorit di detail.
4. Butir 2, label tab ke Common.
5. Butir 1, coverage modul lokal dan ringkasan di log CI.
6. Butir 5, pemanggil `UseCase`. Lakukan setelah butir 6 bila keduanya belum masuk.
7. Butir 7, `RestaurantRow` ke Common.
8. Butir 3, modul About. Lakukan terakhir. Butir ini membalik catatan "About tetap di aplikasi utama". Kalimat itu tetap berlaku sampai butir ini diminta.

## 1. Coverage modul lokal dan ringkasannya di log CI

Sumber: komentar pada `-enableCodeCoverage YES` di `.github/workflows/build.yml`.

> Code coverage sudah aktif, tetapi kode di modul lokal belum ikut terukur. Coba periksa target yang dikumpulkan coverage-nya dan tampilkan ringkasannya di log CI.

### Kenapa ini masalah

Workflow sudah menyalakan coverage dan menyimpan `TestResults.xcresult`. Scheme `MejaKota` tidak menghidupkan code coverage dan tidak memuat daftar target. Yang terdaftar di scheme hanya `MejaKota.app` dan `MejaKotaTests`. `Home`, `Detail`, `Favorite`, dan `Common` hanya dependensi implisit, jadi laporan mudah berhenti di target aplikasi. Log Actions juga belum mencetak ringkasan target, padahal artifact `xcresult` tidak dibaca reviewer sebagai daftar target.

### Yang diubah

1. Pada `TestAction` di `MejaKota.xcodeproj/xcshareddata/xcschemes/MejaKota.xcscheme`, kumpulkan coverage semua target:

```xml
codeCoverageEnabled = "YES"
onlyGenerateCoverageForSpecifiedTargets = "NO"
```

Jangan menambah elemen `CodeCoverageTargets`. Daftar itu yang membatasi laporan ke target aplikasi.

2. Perintah tes di workflow tetap `-enableCodeCoverage YES` dan `-resultBundlePath TestResults.xcresult`. Destination CI tetap iPhone 17, OS 27.0.

3. Tambah langkah setelah Test, sebelum unggah artifact. Langkah ini berjalan bila tes lulus:

```bash
xcrun xccov view --report --only-targets TestResults.xcresult
for target in Home Detail Favorite Common; do
  echo "--- ${target} ---"
  xcrun xccov view --report --files-for-target "${target}" TestResults.xcresult
done
```

Nama di loop mengikuti nama yang dicetak `--only-targets`. Bila Xcode memakai nama lain, samakan loop dengan nama itu. Langkah gagal bila bundle tidak terbaca atau salah satu dari empat modul tidak ada. Tidak ada ambang persentase. Berkas UI yang tidak dijalankan tes boleh tetap 0%. Codecov tidak dipasang.

4. Sebelum push, buktikan di mesin ini. Destination lokal memakai iPhone 16, sesuai `plan/dev-2/progress.md`. Hapus `xcresult` lama sebelum mengulang, karena `xcodebuild` menolak menimpa bundle yang sudah ada. Hapus bundle lokal setelah dicek. Jangan di-commit.

Bila sesudah scheme diubah empat modul masih tidak muncul: pastikan tidak ada daftar `CodeCoverageTargets`, buat ulang bundle dari nol, lalu ulangi. Bila masih hilang, tambahkan `MejaKota.xctestplan` yang menyalakan code coverage tanpa filter target, dan arahkan `TestAction` ke plan itu (`shouldAutocreateTestPlan` menjadi `NO`). Jangan menambah `unsafeFlags` di `Package.swift`.

### Yang dicek

- Log lokal `xccov` memuat target `Home`, `Detail`, `Favorite`, dan `Common`, masing-masing dengan berkas.
- Workflow CI tetap lulus build, tes, unggah artifact, dan SwiftLint. Log langkah ringkasan memuat empat modul itu.
- Simulator CI tidak diganti.

### Status

Belum dikerjakan.

## 2. Label tab ikut bahasa perangkat

Sumber: komentar pada `Label("Beranda", systemImage: "house")` di `MejaKota/App/ContentView.swift`.

> Teks antarmuka ini masih ditulis langsung di kode, sehingga tidak ikut berubah saat bahasa perangkat diganti. Sebaiknya pindahkan ke resource localization di modul Common.

### Kenapa ini masalah

`Packages/Common` sudah punya tabel `en` dan `id`, plus `String.localized()`. Isinya kalimat muat, gagal, kota, dan peringkat. Tiga label tab masih literal di `ContentView`: "Beranda", "Favorit", dan "Tentang". Komentar menempel di Beranda. Dua label lain di view yang sama gagal untuk alasan yang sama. Target aplikasi sudah menautkan produk `Common`. `ContentView` belum mengimpornya.

Teks lain yang masih literal — judul "Meja Kota", prompt cari, keadaan kosong, dan salinan di detail — tidak termasuk butir ini.

### Yang diubah

Tambah tiga kunci di `CommonText` dan di kedua `Localizable.strings`.

| Kunci | Indonesia | English |
|---|---|---|
| `tab_home` | Beranda | Home |
| `tab_favorite` | Favorit | Favorites |
| `tab_about` | Tentang | About |

`ContentView` mengimpor `Common` dan memakai kunci itu:

```swift
Label(CommonText.tabHome.localized(), systemImage: "house")
Label(CommonText.tabFavorite.localized(), systemImage: "heart")
Label(CommonText.tabAbout.localized(), systemImage: "person")
```

Nama aplikasi dan nama orang tidak dipindah di butir ini.

### Yang dicek

- Bahasa Indonesia: tab tetap Beranda, Favorit, Tentang.
- Bahasa English pada skema atau simulator: tab menjadi Home, Favorites, About.
- Empat layar tetap terbuka dari tab yang sama.

### Status

Belum dikerjakan.

## 3. About menjadi modul sendiri

Sumber: komentar pada `struct AboutView` di `MejaKota/Module/About/View/AboutView.swift`.

> Fitur About masih berada di target aplikasi utama. Agar pemisahan fiturnya konsisten, kamu bisa mempertimbangkan modul tersendiri seperti fitur lainnya.

### Kenapa ini masalah

Home, Detail, Favorite, dan Common sudah package lokal. About masih satu view di target aplikasi: foto `profilePhoto`, nama Chairul Amri, dan judul Tentang. Tidak ada presenter, use case, atau data.

Catatan lama di `plan/dev-2/README.md`, `plan/dev-2/progress.md`, `plan/dev-2/rencana-direktori-clean-architecture.md`, dan `.cursor/rules/project-structure.mdc` menyuruh About tinggal di aplikasi. Butir ini membalik bagian About dari catatan itu. Tab dan `AppContainer` tetap di aplikasi. Penanganan yang dipilih: package presentasi saja, foto yang sama ikut pindah.

### Yang diubah

1. Buat `Packages/About` dengan pola package lain: tools 6.0, iOS 18, bahasa Swift 5, produk `About`. Dependensi hanya `Common`. Tanpa Core, Alamofire, atau Realm. Tanpa folder Domain atau Data kosong.

```text
Packages/About/Package.swift
Packages/About/Sources/About/Presentation/View/AboutView.swift
Packages/About/Sources/About/Media.xcassets/profilePhoto.imageset/
```

`Package.swift` memproses katalog dengan `.process("Media.xcassets")`. Salin `profilePhoto.jpg` dan `Contents.json` yang sudah ada. Jangan membuat foto baru.

2. `AboutView` menjadi `public`. Gambar memakai bundle modul:

```swift
Image("profilePhoto", bundle: .module)
```

`Text("Chairul Amri")` tetap literal, karena itu nama yang wajib terlihat. Judul navigasi memakai `CommonText.tabAbout` dari butir 2. Bila butir 2 belum masuk, kunci `tab_about` dibuat di sini. Label aksesibilitas pindah ke Common:

| Kunci | Indonesia | English |
|---|---|---|
| `about_photo` | Foto Chairul Amri | Photo of Chairul Amri |

3. Daftarkan package lokal di `MejaKota.xcodeproj` dengan pola `Packages/Home`, lalu tautkan produk `About` ke target `MejaKota`. `ContentView` mengimpor `About` dan tetap memasang `AboutView()` pada tab ketiga.

4. Hapus `MejaKota/Module/About/View/AboutView.swift` dan imageset `profilePhoto` dari asset aplikasi. Satu foto cukup, yaitu yang di modul.

5. Di berkas catatan yang disebut di atas, ganti kalimat "About tetap di aplikasi" menjadi: About ada di `Packages/About`. Tab dan `AppContainer` tetap di target aplikasi. Pohon folder di `project-structure.mdc` mengikuti jalur baru.

### Yang dicek di simulator iPhone 16

- Tab Tentang menampilkan Chairul Amri dan foto yang sama, tanpa jaringan.
- VoiceOver pada foto membaca label dari tabel bahasa yang aktif.
- Beranda, detail, dan favorit tidak berubah.
- Build lulus. Tes `MejaKotaTests` lulus.

### Yang tidak berubah

Wireframe, `AppContainer`, dan susunan tab. About tidak mendapat repository atau presenter.

### Status

Belum dikerjakan.

## 4. Pengguna tahu bila favorit di detail gagal

Sumber: komentar pada cabang `.failure` di `Packages/Detail/Sources/Detail/Presentation/Presenter/DetailPresenter.swift`, di dalam `toggleFavorite()`.

> Saat tambah atau hapus favorit gagal, pengguna belum mendapat pemberitahuan. Sebaiknya tampilkan umpan balik singkat agar pengguna tahu aksinya tidak berhasil.

### Kenapa ini masalah

`toggleFavorite()` pada kegagalan hanya mengembalikan `isUpdatingFavorite` ke `false`, lalu `refreshFavorite()`. Hati kembali mengikuti database dan layar detail tetap utuh. Tidak ada teks. Pengguna tidak bisa membedakan ketukan yang gagal dari ketukan yang tidak melakukan apa-apa.

Daftar favorit sudah memakai `favoriteRemoveFailed`, dan pesan itu mengganti seluruh daftar. Detail tidak mengikuti pola itu, karena deskripsi, menu, dan ulasan harus tetap di layar. Kalimat daftar itu juga hanya menyebut hapus, sedangkan jalur ini mencakup tambah dan hapus.

### Yang diubah

1. Tambah satu kunci di Common.

| Kunci | Indonesia | English |
|---|---|---|
| `favorite_update_failed` | Favorit gagal diperbarui. Coba lagi. | The favorite could not be updated. Try again. |
| `dismiss` | Oke | OK |

2. `DetailPresenter` menyimpan pesan yang sudah dilokalkan, mengikuti `loadFailureMessage`. Tambah `@Published private(set) var favoriteFailureMessage: String?`. Awal `toggleFavorite()` mengosongkannya. Pada `.failure`, isi pesan itu, lalu tetap panggil `refreshFavorite()`. Tambah `clearFavoriteFailure()` yang mengosongkan pesan. State detail tidak menjadi `.failed`.

3. `DetailView` menampilkan alert pada root `content`. Judul alert adalah kalimat itu. Satu tombol memakai `CommonText.dismiss`. Menutup alert memanggil `clearFavoriteFailure()`.

### Yang dicek

- Tes domain yang sudah ada tetap lulus. Butir ini tidak menambah tes Realm.
- Di simulator, hati yang berhasil tetap menambah dan menghapus.
- Kegagalan bisa dilihat dengan memutus jalur simpan. Layar detail tetap menampilkan restoran, alert menampilkan kalimat Indonesia, dan hati tidak berpindah ke keadaan yang belum tersimpan.
- Menutup alert menghilangkan pesan. Ketukan berikutnya tidak memunculkan alert lama.

### Status

Belum dikerjakan.

## 5. Pemanggil daftar bergantung pada `UseCase`

Sumber: komentar pada `execute(request:)` di `Packages/Home/Sources/Home/Domain/UseCase/HomeInteractor.swift`.

> Method dari generic protocol UseCase ini sudah diimplementasikan, tetapi belum dipakai dalam alur aplikasi. Agar abstraksinya bermanfaat, coba buat layer pemanggil bergantung pada protocol generic tersebut.

### Kenapa ini masalah

`HomeInteractor` mengadopsi `UseCase` dari Core, dengan `Request = Void` dan `Response = [Restaurant]`. `execute` hanya meneruskan ke `getRestaurants()`. `HomePresenter` memegang `HomeUseCase` dan memanggil `getRestaurants()`. Tidak ada pemanggilan `.execute(` di proyek. Protocol generik di Core tag `1.0.0` tidak perlu diubah.

`SearchInteractor`, `DetailInteractor`, dan `FavoriteInteractor` punya `execute` yang juga tidak dipanggil. Komentar ini menempel di daftar Home. Ketiga method itu tidak diubah di butir ini. Presenter detail dan favorit juga memakai method yang tidak terpetakan ke satu `execute`, yaitu status hati, tambah, dan hapus.

### Yang diubah

1. `HomePresenter` menjadi generik atas use case daftar:

```swift
public final class HomePresenter<ListUseCase: UseCase>: ObservableObject
where ListUseCase.Request == Void, ListUseCase.Response == [Restaurant] {
    private let listUseCase: ListUseCase
    private let searchUseCase: SearchUseCase
}
```

Inisializer menerima `listUseCase` dan `searchUseCase` dari luar. Cabang daftar memanggil `listUseCase.execute(request: nil)`. Cabang cari tetap `searchUseCase.search(query:)`. Bila butir 6 sudah masuk, cabang itu tetap memakai query yang sudah dipotong.

2. `HomeView` sudah generik atas `Destination`. Tambahkan parameter `ListUseCase` dengan batasan yang sama, dan simpan `HomePresenter<ListUseCase>`. View tetap menerima presenter dari luar.

3. `ContentView` membawa batasan yang sama supaya bisa menyimpan presenter. View itu tidak membuat interactor.

4. `AppContainer` mendaftarkan `HomeInteractor`, lalu `HomePresenter<HomeInteractor>`. `makeHomePresenter()` mengembalikan spesialisasi itu. Registrasi `HomeUseCase` dihapus. `MejaKotaApp` tetap mengambil presenter dari container.

5. `HomeInteractor` hanya mengadopsi `UseCase`. `execute` memanggil `repository.getRestaurants()`. Method publik `getRestaurants()` pada interactor dihapus. Hapus `HomeUseCase.swift`. Protocol repository dan data source tetap memakai `getRestaurants()`.

6. `HomeInteractorTests` memanggil `execute(request: nil)` untuk keberhasilan dan kegagalan. Isi yang diperiksa tidak berubah.

### Yang dicek

- `MejaKotaTests` lulus.
- Di iPhone 16, daftar tetap termuat. Kata `kafe` tetap mencari. Mengosongkan kolom cari mengembalikan daftar.
- Presenter tidak menyebut `HomeUseCase` atau `getRestaurants()`.

### Yang tidak berubah

`SearchUseCase`, `DetailUseCase`, `FavoriteUseCase`, dan `RestaurantFavoriteUseCase`. Core tidak mendapat tag baru.

### Status

Belum dikerjakan.

## 6. Spasi tidak dihitung sebagai pencarian

Sumber: komentar pada `if query.isEmpty` di `Packages/Home/Sources/Home/Presentation/Presenter/HomePresenter.swift`.

> Kata kunci yang hanya berisi spasi masih dianggap sebagai pencarian dan menghasilkan daftar kosong. Coba bersihkan kata kunci sebelum menentukan apakah perlu memuat daftar atau mencari.

### Kenapa ini masalah

`restaurants(for:)` memuat daftar hanya bila `query.isEmpty`. `"   "` tidak kosong, jadi masuk `search`. `SearchInteractor` sudah memotong spasi, lalu mengembalikan daftar kosong tanpa memanggil API. Presenter menghitung `showsNoSearchMatch` dari query yang belum dipotong, sehingga `"   "` tampil sebagai "Tidak ada restoran untuk kata itu."

Keputusan daftar atau cari harus terjadi setelah pemotongan, di presenter. Pemotongan di interactor tetap ada sebagai penjaga kedua.

### Yang diubah

Di `fetch`, potong query sekali sebelum memilih jalur:

```swift
let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
latestQuery = trimmed
```

`restaurants(for:)` dan `showsNoSearchMatch` memakai `trimmed`. Query kosong setelah dipotong memanggil jalur daftar yang sedang ada: `getRestaurants()`, atau `execute(request: nil)` bila butir 5 sudah masuk. Isi kolom cari tidak diubah, jadi spasi yang diketik pengguna tetap terlihat.

`SearchInteractor.search` tidak diubah.

### Yang dicek

- Kolom kosong menampilkan daftar.
- Hanya spasi atau baris baru menampilkan daftar, bukan kalimat pencarian kosong.
- `kafe` tetap mencari. `kafe` dengan spasi di pinggir tetap mencari `kafe`.
- "Coba Lagi" mengulang query yang sudah dipotong.
- Tes yang sudah ada lulus.

### Status

Selesai. `fetch` memotong spasi dan baris baru sebelum memilih daftar atau cari. Kolom cari tidak diubah. `SearchInteractor` tetap memotong lagi. `HomePresenterTests` memeriksa query spasi memuat daftar dan mengulang lewat `load()`, serta `  kafe  ` mencari `kafe`. Kedua tes itu lulus di iPhone 16, bersama `MejaKotaTests` sebelumnya. Daftar awal tampil di simulator.

## 7. Satu `RestaurantRow` di Common

Sumber: komentar pada `struct RestaurantRow` di `Packages/Home/Sources/Home/Presentation/View/RestaurantRow.swift`.

> Komponen ini berulang di beberapa modul. Agar lebih mudah dirawat, pertimbangkan memusatkannya di satu modul bersama dengan arah dependensi yang tetap rapi.

### Kenapa ini masalah

`RestaurantRow` di Home dan di Favorite isinya sama: gambar 96 pt, nama, kota, dan bintang. Keduanya sudah mengimpor `Common` dan `Core`. Menyimpan baris di Home akan membuat Favorite bergantung pada Home. Common tidak bergantung pada fitur, jadi arah yang ada tetap rapi bila baris pindah ke sana.

### Yang diubah

1. Pindahkan satu salinan ke `Packages/Common/Sources/Common/RestaurantRow.swift`. Jadikan `public`, termasuk inisializer. Common tidak memakai folder lapisan. Hapus kedua salinan lama.

2. `Packages/Common/Package.swift` bergantung pada Core, `from: "1.0.0"`, produk `Core`, paket `meja-kota-core`. SwiftUI dipakai sebagai framework sistem. Jangan mengarah ke branch `main` atau `master`.

3. `HomeView` dan `FavoriteView` sudah mengimpor `Common`. Keduanya memakai `RestaurantRow` dari sana.

4. Perbarui pohon di `.cursor/rules/project-structure.mdc`: `RestaurantRow.swift` ada di Common, dan hilang dari Home serta Favorite.

### Yang dicek

- Baris di Beranda dan Favorit tetap menampilkan nama, gambar 96 pt dengan sudut 8 pt, kota, dan peringkat. Kota kosong dan peringkat kosong tetap memakai kalimat Common.
- Detail tidak mengimpor baris ini.
- Favorite tidak mengimpor Home. Home tidak mengimpor Favorite.
- Build dan `MejaKotaTests` lulus.

### Status

Belum dikerjakan.

## 8. SwiftLint memeriksa `Packages`

Sumber: komentar pada `included` di `.swiftlint.yml`.

> Daftar included belum mencakup folder Packages, sehingga kode modul tidak ikut diperiksa. Sebaiknya perluas cakupan konfigurasinya.

### Kenapa ini masalah

`included` hanya memuat `MejaKota` dan `MejaKotaTests`. Langkah CI menjalankan `swiftlint lint` dari akar repositori, jadi seluruh `Packages/` tidak diperiksa. `analyzer_rules` tetap tidak jalan lewat `lint`. Itu sudah dipisah di putaran pertama dan tidak diubah di sini.

### Yang diubah

```yaml
included:
  - MejaKota
  - MejaKotaTests
  - Packages
```

Jalankan `swiftlint lint` dari akar repositori. Perbaiki setiap pelanggaran di `Packages`. Jangan mematikan aturan agar perintah itu hijau. Bila lint masuk ke `.build` atau `.swiftpm`, tambahkan jalur itu ke `excluded`. Sumber modul tidak dimasukkan ke `excluded`.

Workflow tidak perlu diubah. Perintah CI sudah membaca `.swiftlint.yml` di akar.

### Yang dicek

- `swiftlint lint` selesai tanpa pelanggaran dan laporannya memuat berkas di `Packages/`.
- Build tetap lulus bila SwiftLint tidak terpasang di mesin Xcode, karena Run Script yang sudah ada tidak diubah.

### Status

Selesai. `included` memuat `Packages`. SwiftLint 0.65.1 memeriksa 73 berkas, termasuk sumber `Packages/Home`, `Packages/Detail`, `Packages/Favorite`, dan `Packages/Common`, tanpa pelanggaran. Tidak ada berkas Swift di `.build` atau `.swiftpm`, jadi `excluded` tidak ditambah. Run Script tidak diubah.
