# Progress submission akhir Meja Kota

Dibuat 30 November 2026. Baca berkas ini sebelum menelusuri proyek. Jangan mengulang submission awal di `plan/dev/` dan jangan mengulang fase 1–10 di `plan/dev-2/`.

Fase 1–11 sudah selesai. Jangan mengulang arsip kecuali pengguna meminta zip baru. Keputusan produk tetap di [keputusan.md](../keputusan.md). Syarat capstone di [submission-akhir.md](../submission-akhir.md). Urutan fase di [README.md](README.md).

Commit lokal terakhir yang memuat fase 4: `f2d2440` — `feat: pindahkan favorit dan Realm ke package Favorite lokal`, branch `main`.

`plan/README.md` bagian "Status saat berkas ini dibuat" masih menyebut template hello tanggal 24 November 2026. Bagian itu usang. Keadaan yang berlaku adalah berkas ini.

Branch `dev` menyimpan seluruh kerja saat ini, termasuk `plan/`, `.cursor/`, dan catatan konteks. Branch `main` hanya menyimpan berkas yang ikut unggahan. Core tidak lagi ada sebagai folder lokal. Aplikasi mengambilnya dari https://github.com/chairoel/meja-kota-core tag `1.0.0`. `README.md` tetap di `main` karena badge CI dibaca dari repository. Kerja berikutnya dilakukan di `dev`.

## Yang sudah selesai

| Fase | Hasil |
|---|---|
| 1 | Package `Packages/Core` lokal. Model `Restaurant`, `RestaurantDetail`, protocol `UseCase`, `Repository`, `Mapper`, `Interactor`, dan `RestaurantFavoriteUseCase`. |
| 2 | Daftar dan pencarian ada di `Packages/Home`. Satu layar. Kata `kafe` mengganti daftar, kata kosong mengembalikan daftar. |
| 3 | Detail ada di `Packages/Detail`. Dibuka hanya dengan `id`. Detail tidak mengimpor Favorite. Hati memakai `RestaurantFavoriteUseCase` dari Core. |
| 4 | Favorit dan Realm ada di `Packages/Favorite`. Tes `MejaKotaTests` lulus. Di iPhone 16 yang aplikasinya baru dihapus, hati Melting Pot menambah baris, menekan lagi menghapus, dan baris favorit membuka detail. |
| 5 | Aplikasi utama hanya merakit. Yang tinggal: `MejaKotaApp`, `ContentView`, `AboutView`, `AppContainer`, dan aset. Sisa `ViewState` serta `StatusContent` di target aplikasi dihapus. Alamofire tidak lagi menjadi produk langsung target aplikasi. |
| 6 | Package `Packages/Common`. Tabel `en` dan `id`. Helper `localized(identifier:)` membaca bundle Common, lalu bundle pemanggil bila identifier tidak ketemu. Kalimat memuat, gagal, coba lagi, kota kosong, dan peringkat kosong dipakai Home, Detail, dan Favorite. |
| 7 | Gambar hubungan modul ada di `Wireframe/modul.png`. Kotak dan panah mengikuti dependency package. Lima PNG layar submission awal tidak diganti. |
| 8 | CI build lulus di GitHub Actions untuk commit `c892f7b`: https://github.com/chairoel/meja-kota/actions/runs/46395637133. Image `xcode-27`, simulator iPhone 17 iOS 27.0. |
| 9 | Tes `MejaKotaTests` dan SwiftLint 0.65.1 lulus di CI untuk commit `84ff9b1`: https://github.com/chairoel/meja-kota/actions/runs/46402662176. Hasil tes tersimpan sebagai artifact. |
| 10 | Core diambil dari https://github.com/chairoel/meja-kota-core tag `1.0.0`. Folder lokal `Packages/Core` dihapus. CI untuk commit `2020fb3` lulus: https://github.com/chairoel/meja-kota/actions/runs/46410683327. Di iPhone 16, daftar, detail, hati, cari `kafe`, dan tentang berjalan. |

Fase 11 selesai. Zip ada di folder induk workspace: `MejaKota-Submission-Akhir.zip`. Isinya satu folder `MejaKota/` dengan proyek, empat package lokal, tes, wireframe, SwiftLint, dan workflow CI. Salinan itu berhasil di-build untuk iPhone 16 iOS 18.3.1. `plan/` dan `.cursor/` tidak ikut.

Pengelompokan direktori di [rencana-direktori-clean-architecture.md](rencana-direktori-clean-architecture.md) selesai untuk package lokal dan aplikasi. `MejaKotaTests` lulus di iPhone 16 iOS 18.3.1 setelah Home, Detail, Favorite, dan pemindahan `AppContainer`. Pengelompokan sumber Core di repository GitHub, tag `1.0.1`, belum dikerjakan dan hanya bila diminta.

Commit proyek itu sudah ada di origin. Di `dev`: `3743f3e`, `5eb4321`, `6cba36d`, dan `6147df1`. Di `main`: `3693a5f`, `6b43afa`, `cf26903`, `010eca5`, dan `0c45df2`. Isi jalur proyek di kedua branch sama. `plan/` dan `.cursor/` hanya di `dev`.

## Bentuk sekarang

```text
meja-kota-core 1.0.0          domain bersama dan protocol generik, dari GitHub
                              sumber di repository itu masih satu folder
Packages/Common/Sources/Common
  CommonText.swift, en.lproj, id.lproj
Packages/Home/Sources/Home
  Domain/Repository, Domain/UseCase
  Data/Remote, Data/Remote/Response, Data/Entity, Data/Mapper, Data/Repository
  Presentation/Presenter, Presentation/State, Presentation/View
Packages/Detail/Sources/Detail
  Domain/Repository, Domain/UseCase
  Data/Remote, Data/Remote/Response, Data/Entity, Data/Mapper, Data/Repository
  Presentation/Presenter, Presentation/State, Presentation/View
Packages/Favorite/Sources/Favorite
  Domain/Repository, Domain/UseCase
  Data/Locale, Data/Locale/Entity, Data/Repository
  Presentation/Presenter, Presentation/State, Presentation/View
MejaKota/App                 MejaKotaApp, ContentView, DI/AppContainer
MejaKota/Module/About/View   AboutView
MejaKotaTests                tes use case, repository, dan bundle Common
```

Folder `Domain`, `Data`, dan `Presentation` ada di dalam satu target package. Folder itu tidak membuat batas kompilasi. Common tidak punya folder lapisan. Favorite tidak punya remote data source dan tidak punya berkas mapper. Model `Restaurant` dan `RestaurantDetail` tetap di Core.

Target aplikasi memakai folder tersinkron `MejaKota/`. Package tidak boleh diletakkan di dalam folder itu. Jangan membuat kembali `MejaKota/Core/` atau `MejaKota/Module/Home`.

Yang ada di target aplikasi:

- `MejaKota/App/MejaKotaApp.swift` membuat presenter sebelum view tampil
- `MejaKota/App/ContentView.swift` memasang tab dan closure navigasi
- `MejaKota/App/DI/AppContainer.swift` mendaftarkan Swinject
- `MejaKota/Module/About/View/AboutView.swift` menampilkan Chairul Amri dan aset `profilePhoto`
- aset `profilePhoto` dan ikon aplikasi

`HomeRemoteDataSource` dan `DetailRemoteDataSource` memegang `Session` di dalam modulnya. Inisialisasi publik hanya menerima `baseURL`, jadi `AppContainer` tidak mengimpor Alamofire. Target aplikasi menautkan RealmSwift karena `AppContainer` mendaftarkan `Realm.Configuration`. Alamofire tetap dependency Home dan Detail.

## Arah dependency

- Core tidak mengimpor Alamofire, Realm, SwiftUI, atau Common.
- Common tidak mengimpor Alamofire, Realm, atau Core. Bahasa pengembangan `en`, nilai yang dibaca pengguna ada di `id`.
- Home mengimpor Common, Core, dan Alamofire. Home tidak mengimpor Detail atau Favorite.
- Detail mengimpor Common, Core, dan Alamofire. Detail tidak mengimpor Home atau Favorite.
- Favorite mengimpor Common, Core, dan RealmSwift. Favorite tidak mengimpor Home atau Detail.
- Aplikasi menautkan Common, Core, Home, Detail, dan Favorite. Scheme `MejaKota` menjalankan aplikasi dengan bahasa Indonesia, supaya framework mengikuti bahasa aplikasi utama.

Navigasi antar modul ada di aplikasi, bukan di dalam modul fitur.

- `HomeView` dan `FavoriteView` generik: `(String) -> Destination`.
- `ContentView` yang membuat `DetailView`.
- `FavoriteView` memanggil `presenter.load()` pada `onDisappear` tujuan navigasi, supaya daftar favorit segar setelah hati di detail berubah.
- Yang dikirim antar layar hanya `id`.

Kontrak hati ada di Core, `RestaurantFavoriteUseCase`: `isFavorite`, `addFavorite`, `removeFavorite`. `FavoriteInteractor` memenuhi protocol itu dan juga `FavoriteUseCase`. `DetailPresenter` hanya melihat protocol Core.

## Injection

`AppContainer.shared` dibuat sebelum view. View tidak membuat presenter. Presenter tidak membuat use case. Use case tidak membuat repository. `AppContainer` tidak dipanggil dari `body`, `onAppear`, atau fungsi muat.

`DetailPresenter` di-resolve dengan argumen `id`:

```swift
container.resolve(DetailPresenter.self, argument: id)
```

`RestaurantFavoriteUseCase` di-resolve ke `FavoriteInteractor` yang sama dengan `FavoriteUseCase`.

Realm didaftarkan di aplikasi, bukan di dalam package:

```swift
Realm.Configuration(
    schemaVersion: 1,
    objectTypes: [FavoriteRestaurantObject.self]
)
```

`FavoriteRestaurantObject` tetap kelas public karena `objectTypes` menunjuk ke kelas di modul Favorite. Publisher locale mengirim `FavoriteRestaurantRecord`. `RestaurantRepository` di modul Favorite yang mengubah record menjadi `Restaurant`. Object Realm tidak dikirim keluar data source.

## Data

API: `https://restaurant-api.dicoding.dev`, tanpa API key.

- Daftar: `GET /list`, gambar `images/medium/{pictureId}`
- Cari: `GET /search?q=`, debounce 400 ms di `HomePresenter`, permintaan lama dibatalkan, kata kosong memuat daftar
- Detail: `GET /detail/{id}`, gambar `images/large/{pictureId}`
- Favorit: salinan lokal `id`, `name`, `city`, `rating`, `imageURL`, `addedAt`. `id` primary key. Urutan daftar `addedAt` menurun.

Package memakai `swift-tools-version: 6.0`, iOS 18, dan `swiftLanguageMode(.v5)`. Versi yang ter-resolve:

- meja-kota-core 1.0.0, identity paket `meja-kota-core`, produk `Core`
- Alamofire 5.12.2
- RealmSwift 20.0.6, identity paket `realm-swift`, realm-core 20.1.5
- Swinject 2.10.0

Di `Packages/Favorite/Package.swift`, produk Realm ditulis `.product(name: "RealmSwift", package: "realm-swift")`. Jangan menulis `package: "Realm"`. Nama itu membuat resolusi gagal dan Xcode menampilkan **Missing package product 'Favorite'**. Jangan menambahkan produk `Realm` bersamaan dengan `RealmSwift`; itu bentrok static/dynamic. `import RealmSwift` cukup untuk data source.

## Tes

Scheme `MejaKota`, destination iPhone 16 (`77005864-4EC1-4FCD-85E6-E1F30FC9007D` pada laptop ini). iPhone 16 Pro memakai runtime yang sama bila iPhone 16 tidak ada.

```bash
xcodebuild test -project MejaKota.xcodeproj -scheme MejaKota \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  -only-testing:MejaKotaTests
```

Tes favorit mengimpor modul `Favorite`, bukan `@testable import MejaKota`. Target tes memakai `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor`, sedangkan package Favorite memakai bahasa Swift 5. Fake repository di tes favorit ditandai `nonisolated` supaya bisa memenuhi protocol package.

## Jangan diulang

- Jangan membuat ulang layar, model, atau package yang sudah ada.
- Jangan mengimpor Favorite dari Detail, atau Home/Detail dari Favorite.
- Jangan memindahkan About, tab, atau `AppContainer` ke package.
- Jangan mengembalikan berkas fitur ke akar `Sources/<Modul>/`. Protocol repository yang mengembalikan model domain tinggal di `Domain/Repository`. Response tinggal di `Data/Remote/Response`. Entity mapper tinggal di `Data/Entity`.
- Jangan membuat `MejaKota/Core/` atau `MejaKota/Module/Home`.
- Jangan menambah CocoaPods, Carthage, atau Codemagic. CI yang direncanakan adalah GitHub Actions, pada fase 8.
- Jangan menyalin sumber TheMealsApp atau Triangle App.
- Jangan membuat wajah baru untuk About. Nama dan foto yang sah: Chairul Amri, aset `profilePhoto`.
- Jangan mengubah `plan/keputusan.md` kecuali pengguna meminta.
- Satu fase per giliran.

## Perangkap yang sudah terjadi

- Kelas Realm yang pindah modul tidak terbaca dari berkas database lama. Sebelum menjalankan aplikasi setelah perubahan skema atau modul Realm, hapus aplikasi Meja Kota dari simulator.
- Xcode bisa menyimpan resolusi paket yang gagal dan tetap menolak build meskipun `Package.swift` sudah benar. Gejalanya **Missing package product 'Favorite'** dengan pesan `unknown package 'Realm'`. Di Xcode: File > Packages > Reset Package Caches, lalu Resolve Package Versions. `xcodebuild -resolvePackageDependencies` sudah bisa lulus sementara Xcode yang sedang terbuka masih memegang kegagalan lama.
- Device Hub, bukan Simulator.app, yang menampilkan simulator pada Xcode ini.
- `git checkout dev -- Packages` tidak menghapus berkas yang sudah pindah folder. Di `main`, hapus jalur lama dengan `git rm` sebelum commit. Salinan Home sempat ganda dan dibersihkan di `6b43afa`.
- Destination `name=iPhone 16` memilih OS terbaru. Di mesin ini iPhone 16 hanya ada di iOS 18.3.1, jadi pakai id `77005864-4EC1-4FCD-85E6-E1F30FC9007D`.

## Fase berikutnya

Tidak ada fase berikutnya. Pengelompokan sumber Core di repository GitHub, tag `1.0.1`, tetap hanya bila diminta. Zip baru hanya bila diminta.
