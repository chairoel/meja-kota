# Fase 3 — Package, folder, dan composition root

Tujuan: fondasi arsitektur terpasang tanpa mengubah layar hello.

## Package

Tambahkan lewat Swift Package Manager, versi rilis stabil:

- Alamofire
- RealmSwift
- Swinject

Pasang ke target aplikasi. Target tes belum mengimpor ketiganya. Catat versi yang ter-resolve di status fase ini.

## SwiftLint

Buat `.swiftlint.yml` di root proyek, sejajar dengan `MejaKota.xcodeproj`:

```yaml
included:
  - MejaKota
  - MejaKotaTests

analyzer_rules:
  - unused_import
  - unused_declaration
```

Tambahkan Run Script pada target aplikasi, sebelum fase compile sources bila Xcode mengizinkan. Skrip:

```bash
if which swiftlint >/dev/null; then
  swiftlint lint --quiet
else
  echo "warning: SwiftLint tidak terpasang. Build tetap dilanjutkan."
fi
```

Bila `swiftlint` tidak ada, build harus tetap berhasil.

`swiftlint lint` tidak menjalankan `analyzer_rules`. `unused_import` dan `unused_declaration` dicek dengan `swiftlint analyze --compiler-log-path` setelah `xcodebuild clean build`. Jangan memanggil `xcodebuild` dari dalam Run Script, karena skrip itu bagian dari build yang sama.

## Folder

Buat berkas Swift kosong yang cukup untuk menahan folder. Satu tipe utama per berkas.

```text
MejaKota/
  App/MejaKotaApp.swift
  Core/DI/AppContainer.swift
  Core/Domain/Model/Restaurant.swift
  Core/Domain/Repository/RestaurantRepositoryProtocol.swift
  Core/Domain/UseCase/HomeInteractor.swift
  Core/Data/Remote/RemoteDataSource.swift
  Core/Data/Locale/LocaleDataSource.swift
  Core/Data/Repository/RestaurantRepository.swift
  Core/Utils/Mapper/RestaurantMapper.swift
  Module/Home/Presenter/HomePresenter.swift
  Module/Home/View/HomeView.swift
```

Isi tiap berkas pada fase ini hanya deklarasi tipe yang masih kosong dan komentar satu baris yang menunjuk fase pengisi. Jangan mengisi logika. `MejaKotaApp` tetap menampilkan hello.

`AppContainer` membuat `Container` Swinject dan punya `static let shared`. Belum ada `register`. View tidak memanggil container.

## Selesai bila

Aplikasi hello masih terbuka di iPhone 16. Alamofire, RealmSwift, dan Swinject selesai di-resolve. Run Script SwiftLint ada. Folder layer ada di target.

## Belum dikerjakan

Model berisi data, tes, jaringan, dan layar daftar.

## Status pengerjaan

Selesai. Alamofire 5.12.2, RealmSwift 20.0.6 (bergantung pada realm-core 20.1.5), dan Swinject 2.10.0 ter-resolve di target aplikasi. Run Script SwiftLint ada sebelum compile sources. User Script Sandboxing dimatikan supaya SwiftLint bisa membaca sumber. Aplikasi hello terbuka di iPhone 16, iOS 18.3.1.
