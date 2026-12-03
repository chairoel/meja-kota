# Rencana direktori Clean Architecture

Status: Langkah 1–6 selesai. Pengelompokan sumber Core di repository GitHub belum dikerjakan dan hanya bila diminta. Berkas ini belum masuk tabel fase di [README.md](README.md). Arsip tetap [fase-11.md](fase-11.md), hanya bila diminta.

## Tujuan

Tiap modul fitur menampilkan tiga lapisan lewat direktori: `Domain`, `Data`, dan `Presentation`. Reviewer yang membuka package bisa melihat peran berkas tanpa membaca isinya.

Ini pengelompokan berkas di dalam target yang sudah ada. Bukan package baru, bukan target baru per lapisan, dan bukan perubahan perilaku.

## Baca dulu

- [keputusan.md](../keputusan.md), bagian Arsitektur. Lapisan dan arah ketergantungan tidak berubah.
- [progress.md](progress.md), bagian Bentuk sekarang. Home, Detail, dan Favorite sudah menjadi package. Core dipakai dari GitHub tag `1.0.0`.
- [materi-modularization.md](../materi-modularization.md), bagian Package Category. Tiap modul fitur memiliki data, domain, dan presentation sendiri.

## Keputusan yang dikunci

- Package tetap `Home`, `Detail`, `Favorite`, `Common`, dan `Core`. Nama produk, `import`, dan tipe `public` tidak berubah.
- Subfolder di dalam `Sources/<NamaTarget>/` tetap satu target Swift Package. `Package.swift` tidak perlu mendaftarkan folder. Swift Package Manager mengompilasi semua berkas `.swift` di bawah target itu.
- Folder tidak membuat batas kompilasi. `HomeView` tetap satu modul dengan `RestaurantResponse`, jadi folder tidak melarang pemakaian tipe Data dari Presentation. Yang menahan aturan lapisan tetap impor dan tipe, seperti sekarang. Rencana ini tidak memecah satu package menjadi tiga target.
- Model domain bersama tetap di Core: `Restaurant` dan `RestaurantDetail`. Modul fitur tidak mendapat folder `Domain/Model` kosong.
- Protocol repository yang mengembalikan model domain tinggal di `Domain/Repository`. Protocol data source yang mengembalikan response atau record tinggal di `Data`.
- Struct perantara mapper, yaitu entity, tinggal di `Data/Entity`. Response JSON tinggal di `Data/Remote/Response`.
- `ViewState` dan `StatusContent` tinggal di modulnya masing-masing, di `Presentation/State`. Jangan digabung ke Common. Nama yang sama di modul berbeda tidak bentrok.
- Common tidak mendapat tiga folder lapisan. Isinya tabel string dan `CommonText`.
- About, tab, dan `AppContainer` tetap di target aplikasi.
- Jangan membuat tipe baru. Mapping di `RestaurantRepository` tetap di dalam repository itu. Jangan menambah `FavoriteMapper` hanya agar ada berkas mapper.
- Jangan mengubah `plan/keputusan.md`.

## Yang tidak berubah

- Layar, salinan teks, endpoint, debounce 400 ms, dan skema Realm `schemaVersion` 1.
- Dependency: Common lewat path, Core dari `https://github.com/chairoel/meja-kota-core` mulai `1.0.0`, Alamofire di Home dan Detail, RealmSwift di Favorite.
- Detail tidak mengimpor Favorite. Home, Detail, dan Favorite tidak saling mengimpor.
- `AppContainer` tetap composition root. View tidak membuat presenter.
- Tes tetap mengimpor nama modul, bukan jalur berkas.
- Lima PNG layar dan `Wireframe/modul.png`. Gambar hubungan modul tidak berubah karena package dan arah panahnya sama.

## Peta Home

Dari `Packages/Home/Sources/Home/` yang sekarang rata, menjadi:

```text
Packages/Home/Sources/Home/
  Domain/
    Repository/HomeRepositoryProtocol.swift
    UseCase/HomeUseCase.swift
    UseCase/HomeInteractor.swift
    UseCase/SearchUseCase.swift
    UseCase/SearchInteractor.swift
  Data/
    Remote/HomeRemoteDataSource.swift
    Remote/HomeRemoteDataSourceProtocol.swift
    Remote/HomeRemoteDataError.swift
    Remote/Response/APIEnvelope.swift
    Remote/Response/RestaurantResponse.swift
    Remote/Response/RestaurantsResponse.swift
    Remote/Response/RestaurantSearchResponse.swift
    Entity/RestaurantListItem.swift
    Mapper/RestaurantListMapper.swift
    Repository/HomeRepository.swift
  Presentation/
    Presenter/HomePresenter.swift
    State/ViewState.swift
    State/StatusContent.swift
    View/HomeView.swift
    View/RestaurantRow.swift
```

`HomeRepositoryProtocol` mengembalikan `[Restaurant]`. Itu domain. `HomeRemoteDataSourceProtocol` mengembalikan `RestaurantsResponse` dan `RestaurantSearchResponse`. Itu data. `RestaurantListItem` adalah entity mapper, bukan model domain.

## Peta Detail

```text
Packages/Detail/Sources/Detail/
  Domain/
    Repository/DetailRepositoryProtocol.swift
    UseCase/DetailUseCase.swift
    UseCase/DetailInteractor.swift
  Data/
    Remote/DetailRemoteDataSource.swift
    Remote/DetailRemoteDataSourceProtocol.swift
    Remote/DetailRemoteDataError.swift
    Remote/Response/APIEnvelope.swift
    Remote/Response/RestaurantDetailResponse.swift
    Remote/Response/RestaurantDetailItemResponse.swift
    Remote/Response/ReviewResponse.swift
    Remote/Response/MenusResponse.swift
    Remote/Response/MenuItemResponse.swift
    Remote/Response/CategoryResponse.swift
    Entity/RestaurantDetailItem.swift
    Entity/RestaurantDetailReview.swift
    Mapper/RestaurantDetailMapper.swift
    Repository/DetailRepository.swift
  Presentation/
    Presenter/DetailPresenter.swift
    State/ViewState.swift
    State/StatusContent.swift
    View/DetailView.swift
```

`RestaurantDetailItem` dan `RestaurantDetailReview` adalah entity. `RestaurantDetailItemResponse` dan `ReviewResponse` adalah response. Keduanya jangan tertukar foldernya.

## Peta Favorite

```text
Packages/Favorite/Sources/Favorite/
  Domain/
    Repository/RestaurantRepositoryProtocol.swift
    UseCase/FavoriteUseCase.swift
    UseCase/FavoriteInteractor.swift
  Data/
    Locale/LocaleDataSource.swift
    Locale/LocaleDataSourceProtocol.swift
    Locale/FavoriteRestaurantRecord.swift
    Locale/Entity/FavoriteRestaurantObject.swift
    Repository/RestaurantRepository.swift
  Presentation/
    Presenter/FavoritePresenter.swift
    State/ViewState.swift
    State/StatusContent.swift
    View/FavoriteView.swift
    View/RestaurantRow.swift
```

Favorite tidak punya remote data source dan tidak punya berkas mapper. Jangan dibuatkan. `FavoriteRestaurantObject` tetap kelas Realm di `Data/Locale/Entity`. `FavoriteRestaurantRecord` tetap struct salinan di `Data/Locale`. Object Realm tidak keluar dari data source.

## Yang tidak dipindah

- `Packages/Common/Sources/Common/CommonText.swift`
- `Packages/Common/Sources/Common/en.lproj/`
- `Packages/Common/Sources/Common/id.lproj/`

Tabel localization Swift Package harus tetap di bawah target `Common`. Memindahkannya ke folder lapisan bisa membuat string tidak terbaca.

- `MejaKota/Module/About/View/AboutView.swift` sudah berada di folder tampilan. About tidak punya domain atau data.
- `MejaKota/App/MejaKotaApp.swift` dan `MejaKota/App/ContentView.swift`.

## Aplikasi utama

`MejaKota/Core/DI/AppContainer.swift` bukan layer Core. Nama folder itu sisa saat Core masih tinggal di target aplikasi. Setelah tiga modul fitur selesai, pindahkan satu berkas itu ke:

```text
MejaKota/App/DI/AppContainer.swift
```

Hapus folder `MejaKota/Core/` bila sudah kosong. Target `MejaKota` memakai folder tersinkron, jadi pemindahan ini tidak membutuhkan suntingan `project.pbxproj`. Isi `AppContainer` tidak berubah.

## Core yang dipublikasikan

Jangan menghidupkan `Packages/Core` lokal dan jangan mengubah dependency `from: "1.0.0"` pada giliran pemindahan Home, Detail, atau Favorite. Aplikasi memakai https://github.com/chairoel/meja-kota-core tag `1.0.0`. Zip submission tidak berisi salinan Core.

Pengelompokan Core adalah langkah terpisah di repository itu, setelah tiga modul lokal selesai dan diminta. API publik tidak berubah, jadi tag-nya patch `1.0.1`. `from: "1.0.0"` sudah menerima patch itu. Bentuk yang dituju:

```text
Sources/Core/
  Domain/Model/Restaurant.swift
  Domain/Model/RestaurantDetail.swift
  Domain/Repository/Repository.swift
  Domain/UseCase/UseCase.swift
  Domain/UseCase/Interactor.swift
  Domain/UseCase/RestaurantFavoriteUseCase.swift
  Data/Mapper/Mapper.swift
```

Core tidak mendapat folder `Presentation`. Presenter tinggal di modul fitur. Jangan menambah folder kosong.

Langkah Core tidak dikerjakan bersama pemindahan package lokal.

## Urutan

1. Home. Pindahkan berkas sesuai peta Home. Jangan sentuh Detail, Favorite, Common, atau aplikasi.
2. Detail. Peta Detail.
3. Favorite. Peta Favorite. Skema Realm tidak berubah, jadi aplikasi di simulator tidak perlu dihapus hanya karena folder object-nya pindah. Kelas dan modulnya tetap `FavoriteRestaurantObject` di modul `Favorite`.
4. Pindahkan `AppContainer` ke `MejaKota/App/DI/`.
5. Perbarui `.cursor/rules/project-structure.mdc` agar pohon folder yang baru menjadi acuan. Jangan mengembalikan jalur monolith `MejaKota/Core/Domain` atau `MejaKota/Module/Home`.
6. Catat hasilnya di [progress.md](progress.md). Jangan arsipkan.

Langkah 5 dan 6 menyusul setelah ketiga modul dan `AppContainer` selesai, bukan di tengah salah satu modul.

## Cara memindahkan

Pakai `git mv` dari root workspace supaya riwayat berkas mengikuti. Contoh:

```bash
git mv Packages/Home/Sources/Home/HomeView.swift \
  Packages/Home/Sources/Home/Presentation/View/HomeView.swift
```

Buat folder tujuan lebih dulu. Setelah satu modul selesai, tidak boleh ada berkas `.swift` yang tertinggal langsung di `Sources/<Modul>/`.

Jangan mengubah isi berkas pada giliran ini: tidak ada impor baru, tidak ada perubahan `public` atau `internal`, tidak ada perubahan `Package.swift`, dan tidak ada perubahan `project.pbxproj`. Package lokal direferensikan sebagai folder. Xcode membaca isinya dari sistem berkas.

## Cek

Setelah tiap modul:

1. Tidak ada `.swift` tertinggal di akar `Sources/<Modul>/`.
2. `Package.swift` modul itu tidak berubah.
3. Jalankan `MejaKotaTests` dengan scheme `MejaKota`, destination iPhone 16.

```bash
xcodebuild test -project MejaKota.xcodeproj -scheme MejaKota \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  -only-testing:MejaKotaTests
```

Setelah langkah 4, build sekali lagi. Layar tidak berubah, jadi simulator cukup sekali pada akhir: daftar termuat, kata `kafe` mengganti daftar, satu baris membuka detail, dan tab Favorit tetap bisa dibuka. Itu memastikan package masih ter-resolve, bukan menguji fitur baru.

## Selesai bila

Home, Detail, dan Favorite masing-masing punya `Domain`, `Data`, dan `Presentation` sesuai peta di atas. Common tetap datar. `AppContainer` ada di `MejaKota/App/DI/`. Tes lulus. Tidak ada package, tag Core, atau perilaku baru.

## Status pengerjaan

Home selesai. Dua puluh berkas pindah ke `Domain`, `Data`, dan `Presentation`. Isi berkas dan `Package.swift` tidak berubah. `MejaKotaTests` lulus di simulator iPhone 16 (iOS 18.3.1).

Detail selesai. Dua puluh satu berkas pindah ke `Domain`, `Data`, dan `Presentation`. `RestaurantDetailItem` dan `RestaurantDetailReview` ada di `Data/Entity`. Response tetap di `Data/Remote/Response`. Isi berkas dan `Package.swift` tidak berubah. `MejaKotaTests` lulus di simulator iPhone 16 (iOS 18.3.1).

Favorite selesai. Tiga belas berkas pindah ke `Domain`, `Data`, dan `Presentation`. `FavoriteRestaurantObject` ada di `Data/Locale/Entity`. `FavoriteRestaurantRecord` ada di `Data/Locale`. Tidak ada folder remote atau mapper. Isi berkas dan `Package.swift` tidak berubah. `MejaKotaTests` lulus di simulator iPhone 16 (iOS 18.3.1).

`AppContainer` selesai dipindah ke `MejaKota/App/DI/AppContainer.swift`. Folder `MejaKota/Core/` sudah tidak ada. Isi berkas dan `project.pbxproj` tidak berubah. `MejaKotaTests` lulus di simulator iPhone 16 (iOS 18.3.1). Aplikasi terbuka dan daftar Beranda termuat, termasuk Melting Pot dan Kafe Kita.

Langkah 5 selesai. `.cursor/rules/project-structure.mdc` memakai pohon `Packages/Home`, `Packages/Detail`, `Packages/Favorite`, `Packages/Common`, dan `MejaKota/App/DI`. Jalur monolith `MejaKota/Core/Domain` dan `MejaKota/Module/Home` tidak dikembalikan.

Langkah 6 selesai. [progress.md](progress.md) mencatat pohon folder dan jalur `MejaKota/App/DI/AppContainer.swift`. Arsip tidak dibuat.
