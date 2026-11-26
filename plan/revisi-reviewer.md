# Revisi dari reviewer

Dikerjakan satu per satu setelah diminta. Butir yang belum berstatus selesai belum diubah di kode.

## 1. Ganti swizzling tab bar dengan modifier SwiftUI

Sumber: komentar pada `MejaKota/App/TabBarPushHiding.swift`.

> Swizzling mengubah perilaku semua UINavigationController dan berisiko bermasalah saat iOS diperbarui. Sebaiknya gunakan modifier bawaan SwiftUI untuk mengatur visibilitas tab bar.

### Kenapa ini masalah

`MejaKotaApp` memanggil `TabBarPushHiding.install()` saat aplikasi mulai. Fungsi itu mengganti implementasi `pushViewController` dan `popViewController` pada kelas `UINavigationController`. Akibatnya setiap navigation controller di proses ikut berubah, bukan hanya stack Beranda dan Favorit. Pembaruan iOS bisa memindahkan atau mengubah method itu, lalu penyembunyian tab bar rusak diam-diam.

Kode sekarang menyembunyikan tab bar sebelum push agar gerak halaman dan tab bar selesai bersamaan. Itu alasan swizzling ada. Reviewer meminta perilaku itu diserahkan ke SwiftUI.

### Yang diubah

1. Hapus `TabBarPushHiding.install()` dari `MejaKotaApp`.
2. Hapus `MejaKota/App/TabBarPushHiding.swift`. Folder `App/` ikut target, jadi file yang tertinggal tetap terkompilasi.
3. Pasang modifier di `DetailView`, karena itu satu-satunya layar yang di-push:

```swift
.toolbarVisibility(.hidden, for: .tabBar)
```

Target aplikasi iOS 18.0, dan `toolbarVisibility(_:for:)` tersedia sejak iOS 18. Modifier diletakkan di `DetailView.body`, berdampingan dengan `navigationTitle`. Beranda dan Favorit sama-sama membuka `DetailView` lewat `navigationDestination`, jadi satu tempat menutup keduanya. Tab Tentang tidak di-push, jadi tab bar-nya tetap terlihat.

### Yang dicek di simulator iPhone 16

- Dari Beranda, buka detail: tab bar tersembunyi. Tombol kembali sistem tetap ada.
- Kembali ke Beranda: tab bar muncul lagi.
- Geser untuk kembali lalu batalkan: tab bar mengikuti layar yang tertinggal.
- Ulangi dari tab Favorit, termasuk saat daftar favorit dimuat ulang setelah detail ditutup.
- Tab Tentang tidak berubah.

Animasi bawaan sistem boleh berbeda dari versi swizzling. Perbedaan itu diterima. Swizzling tidak dikembalikan hanya agar gerak tab bar lebih rapat.

### Status

Selesai. `TabBarPushHiding` dihapus. `NavigationStack` tetap di dalam tiap tab. `DetailView` memakai `.toolbarVisibility(.hidden, for: .tabBar)`.

## 2. Batalkan request Alamofire saat subscription dibatalkan

Sumber: komentar pada `MejaKota/Core/Data/Remote/RemoteDataSource.swift`, di `return Future` pada `request`.

> Dengan Future, pembatalan subscription tidak menghentikan request Alamofire yang sedang berjalan. Coba manfaatkan dukungan Combine dari Alamofire agar request ikut dibatalkan.

### Kenapa ini masalah

`request` membungkus `AF.request` di dalam `Future`. `Future` menjalankan penutupan itu saat ada subscriber, lalu request Alamofire hidup sendiri. `cancel()` pada subscriber tidak sampai ke `DataRequest`.

`HomePresenter.fetch` sudah benar di sisi Combine: `requestCancellables.removeAll()` membatalkan subscription sebelum pencarian baru. Setelah debounce 400 ms, kata yang baru mengganti permintaan lama. Yang batal hanya subscription. Request `/search` atau `/list` yang sudah terkirim tetap berjalan sampai server menjawab.

`getRestaurants()`, `searchRestaurants(query:)`, dan `getRestaurant(id:)` memakai helper yang sama, jadi detail dan daftar ikut pola ini.

### Yang diubah

Ubah isi `request` di `RemoteDataSource` saja. Tanda tangan tetap `AnyPublisher<Response, Error>`. Alamofire tetap di dalam file ini. Domain, repository, dan presenter tidak diubah.

1. URL yang gagal diurai mengembalikan `Fail(error: RemoteDataError.invalidURL)`, sama seperti sekarang.
2. Request yang sah memakai publisher Combine Alamofire, bukan `Future`:

```swift
AF.request(url, method: .get, parameters: parameters, encoding: URLEncoding.default)
    .validate(statusCode: 200..<300)
    .publishDecodable(type: Response.self)
    .tryMap { response in
        let decoded = try response.result.get()
        if decoded.error {
            throw RemoteDataError.rejected
        }
        return decoded
    }
    .mapError { $0 as Error }
    .eraseToAnyPublisher()
```

`publishDecodable` mengembalikan `DataResponsePublisher`. Membatalkan subscriber memanggil `request.cancel()` di Alamofire. `tryMap` mempertahankan aturan sekarang: `error == true` pada amplop API menjadi `RemoteDataError.rejected`, dan kegagalan HTTP atau decode tetap `Error`.

Saat butir ini dikerjakan, satu kalimat di `.cursor/rules/architecture-meja-kota.mdc` dan di `plan/dev/fase-6.md` yang mewajibkan Alamofire di dalam `Future` ikut diganti. Kalimat itu yang mendorong pola yang dikomentari reviewer. `keputusan.md` tetap memakai Alamofire di `RemoteDataSource`.

### Yang dicek

- `MejaKotaTests` tetap lulus. Tes domain memakai repository palsu, jadi tidak memanggil Alamofire.
- Di simulator iPhone 16, ketik cepat di kolom cari. Daftar yang tampil milik kata terakhir, bukan jawaban request yang sudah diganti.
- Matikan jaringan: Beranda menampilkan "Restoran gagal dimuat. Periksa koneksi, lalu coba lagi." dan tombol coba lagi masih memuat ulang.
- Buka detail: data detail tetap muncul. Gagal muat tetap bisa ditekan "Coba Lagi".

### Status

Selesai. `request` memakai `publishDecodable`. URL yang tidak valid tetap `Fail` dengan `RemoteDataError.invalidURL`.

## 3. Abstraksi data source pada RestaurantRepository

Sumber: komentar pada `MejaKota/Core/Data/Repository/RestaurantRepository.swift`, di properti `remoteDataSource`.

> Ketergantungan pada class konkret dan instance global membuat bagian ini sulit diganti saat pengujian. Agar lebih fleksibel, kamu bisa memakai abstraksi dan memberikan dependency dari luar.

### Kenapa ini masalah

`RestaurantRepository` sudah menerima kedua data source lewat `init`, dan `AppContainer` yang membuatnya. Yang dikunci adalah tipenya: `RemoteDataSource` dan `LocaleDataSource`. Keduanya kelas konkret. Tes tidak bisa menyodorkan pengganti tanpa ikut membawa Alamofire atau Realm.

Instance global ada di dalam kelas remote. `request` memanggil `AF.request`. `AF` adalah session bersama Alamofire, bukan nilai yang diterima dari luar. Repository sendiri tidak membuat data source.

Komentar menempel di properti remote. Properti locale satu baris di bawahnya berbentuk sama, jadi keduanya ikut diubah. Kalau hanya remote yang menjadi protocol, tes repository tetap membuka Realm untuk favorit.

Protocol ini tinggal di layer Data. Method remote mengembalikan `RestaurantsResponse`, `RestaurantSearchResponse`, dan `RestaurantDetailResponse`. Method locale mengembalikan `FavoriteRestaurantRecord`. Tipe itu tidak naik ke Domain.

### Yang diubah

1. Tambah `RemoteDataSourceProtocol` di `MejaKota/Core/Data/Remote/RemoteDataSourceProtocol.swift`. Isinya tiga method yang sudah ada: `getRestaurants()`, `searchRestaurants(query:)`, dan `getRestaurant(id:)`. `RemoteDataSource` mengadopsi protocol itu.
2. Tambah `LocaleDataSourceProtocol` di `MejaKota/Core/Data/Locale/LocaleDataSourceProtocol.swift`. Isinya `getFavorites()`, `isFavorite(id:)`, `addFavorite(_:)`, dan `removeFavorite(id:)`. `LocaleDataSource` mengadopsi protocol itu.
3. Ubah properti dan parameter `RestaurantRepository` ke kedua protocol. Pemanggilan di dalam repository tidak berubah.
4. `RemoteDataSource` menerima `Session` Alamofire lewat `init`. Pemanggilan `AF.request` pada butir 2 menjadi `session.request`, dengan rantai `publishDecodable` yang sama. `AppContainer` membuat `RemoteDataSource()` tanpa session khusus, dan kelas memakai session bawaan sebagai nilai awal.
5. `AppContainer` mendaftarkan protocol, bukan kelas konkret:

```swift
container.register(RemoteDataSourceProtocol.self) { _ in
    RemoteDataSource()
}

container.register(LocaleDataSourceProtocol.self) { resolver in
    LocaleDataSource(
        configuration: required(resolver, Realm.Configuration.self)
    )
}
```

Factory repository mengambil kedua protocol itu. `AppContainer.shared` tetap composition root. View, presenter, dan use case tidak membuat data source.

6. Tambah `MejaKotaTests/RestaurantRepositoryTests.swift`. Tes membuat `RestaurantRepository` dengan remote palsu dan locale palsu, lalu memeriksa satu daftar terpetakan dan satu favorit. Tes ini tidak mengimpor Alamofire atau Realm. Tes use case yang memakai `FakeRestaurantRepository` dibiarkan.

Butir 2 dan butir 3 bertemu di method `request`. Kerjakan butir 2 lebih dulu, lalu butir 3 mengganti `AF` dengan `session` pada publisher yang sama.

### Yang dicek

- `MejaKotaTests` lulus, termasuk tes repository yang baru.
- Aplikasi tetap build. Beranda, pencarian, detail, dan favorit memakai jalur yang sama karena hanya tipe ketergantungan yang berubah.
- Di simulator iPhone 16, daftar tetap termuat, hati masih menambah dan menghapus, dan tab Favorit menampilkan simpanan itu.

### Status

Selesai. Repository bergantung pada `RemoteDataSourceProtocol` dan `LocaleDataSourceProtocol`. `RemoteDataSource` menerima `Session`. Tes repository memakai data source palsu.

## 4. Pindahkan path gambar favorit ke Data

Sumber: komentar pada `mediumImageURL` di `MejaKota/Module/Detail/Presenter/DetailPresenter.swift`.

> Pengaturan path URL gambar API merupakan urusan layer Data. Coba pindahkan keputusan ini ke sisi Data agar Presenter tidak bergantung pada format API.

### Kenapa ini masalah

Saat hati ditekan, presenter menyalin `RestaurantDetail` menjadi `Restaurant` dan mengganti `/images/large/` menjadi `/images/medium/`. Path itu format API. `RestaurantMapper` sudah yang merakit URL dari `pictureId`: medium untuk daftar, large untuk detail.

### Yang diubah

1. Tambah `listImageURL` pada `RestaurantDetail`.
2. `RestaurantMapper.mapDetailResponseToDomain` mengisi `imageURL` dari host large dan `listImageURL` dari host medium. Keduanya dari `pictureId`, lewat `imageURL(pictureId:host:)` yang sudah ada.
3. `DetailPresenter.favoriteRestaurant` memakai `detail.listImageURL`. Hapus `mediumImageURL`.
4. `DetailView` tetap memakai `detail.imageURL`. Perbarui pembuat `RestaurantDetail` di `DetailInteractorTests`.

### Yang dicek

- Detail tetap memakai gambar large.
- Setelah ditambah ke favorit, baris Favorit memakai gambar medium.
- Presenter tidak lagi memuat string `/images/large/` atau `/images/medium/`.

### Status

Selesai. `RestaurantDetail.listImageURL` diisi mapper dari host medium. Presenter menyalin field itu saat menyimpan favorit. Layar detail tetap memakai `imageURL`.

## 5. DetailView memegang presenter-nya

Sumber: komentar pada `@ObservedObject` di `MejaKota/Module/Detail/View/DetailView.swift`.

> Presenter dibuat di navigationDestination, tetapi view ini hanya mengamatinya, sehingga presenter bisa terganti dan detail terus loading. Coba gunakan property wrapper yang membuat view memiliki dan mempertahankan presenternya.

### Kenapa ini masalah

`HomeView` dan `FavoriteView` membuat `DetailPresenter` di dalam closure `navigationDestination`. `DetailView` memakai `@ObservedObject`, jadi hanya mengamati objek yang diteruskan. Saat body induk dievaluasi lagi, closure itu membuat presenter baru dan view mengikutinya. Presenter baru mulai dari `.loading`. `.task` tidak selalu berjalan lagi, sehingga layar tetap "Memuat detail...".

`HomePresenter` dan `FavoritePresenter` tetap `@ObservedObject`. Keduanya dibuat sekali di `MejaKotaApp` dan dipegang di sana.

### Yang diubah

Di `DetailView`, ganti wrapper menjadi `@StateObject` dan simpan presenter pertama lewat initializer:

```swift
@StateObject private var presenter: DetailPresenter

init(presenter: DetailPresenter) {
    _presenter = StateObject(wrappedValue: presenter)
}
```

`navigationDestination` di Beranda dan Favorit tidak dipindah. Pembuatan presenter tetap di luar view, sesuai aturan injeksi. `@StateObject` yang menahan instance pertama selama view yang sama tampil.

### Yang dicek di simulator iPhone 16

- Buka detail dari Beranda. Data tampil, bukan berhenti di "Memuat detail...".
- Ubah kata pencarian di belakangnya, atau putar orientasi. Detail yang sedang terbuka tidak kembali ke loading dan tidak berganti restoran.
- Kembali, buka restoran lain. Detail mengikuti id yang baru.
- Ulangi dari tab Favorit.

### Status

Selesai. `DetailView` memakai `@StateObject` dan menyimpan presenter pertama lewat initializer.

## 6. HomeView: muat seperlunya, dan satukan status kosong

Dua komentar pada `MejaKota/Module/Home/View/HomeView.swift`.

### 6a. Jangan muat ulang setiap kembali ke tab

> Data diambil lagi setiap kembali ke tab ini, sehingga posisi scroll ikut hilang. Pertimbangkan kondisi untuk memuat data hanya saat dibutuhkan.

`.task` pada `HomeView` berjalan lagi saat tab Beranda muncul kembali. `load()` selalu masuk ke `fetch`, dan `fetch` mengubah `state` menjadi `.loading`. `List` diganti `ProgressView`, jadi posisi scroll hilang.

`HomePresenter` mendapat `loadIfNeeded()`. Method itu memanggil `load()` hanya saat `state` masih `.loading`, yaitu sebelum permintaan pertama selesai. Saat state sudah `.loaded` atau `.failed`, kembali ke tab tidak meminta data lagi. Tombol "Coba Lagi" tetap memanggil `load()`. Pencarian tetap lewat `updateQuery`. `FavoriteView` tidak diubah di butir ini.

Cek di simulator: gulir daftar, pindah ke Favorit, kembali ke Beranda. Posisi scroll tetap. Pertama kali buka aplikasi, daftar tetap dimuat. Gagal jaringan tetap menampilkan "Coba Lagi".

### 6b. Satu komponen untuk `statusContent`

> Kode dengan fungsi serupa ditulis berulang di beberapa file. Agar lebih mudah dirawat, kamu bisa menjadikannya komponen atau helper yang dipakai bersama.

`statusContent` yang sama ada di `HomeView`, `FavoriteView`, dan `DetailView`: isi di tengah, lebar penuh, padding 16.

Buat `MejaKota/Module/Shared/StatusContent.swift`. Tiga view itu memakai `StatusContent`, lalu fungsi privatnya dihapus. Teks loading, gagal, dan kosong tetap di masing-masing layar.

```swift
struct StatusContent<Content: View>: View {
    @ViewBuilder private let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(16)
    }
}
```

### Status

Selesai. `HomePresenter.loadIfNeeded()` memuat hanya saat state masih `.loading`. `StatusContent` dipakai Beranda, Favorit, dan Detail.

## 7. Uji `isFavorite` di FavoriteInteractor

Sumber: komentar pada `testAddThenReadThenRemove` di `MejaKotaTests/FavoriteInteractorTests.swift`.

> Pengujian ini belum mencakup isFavorite pada interactor. Coba verifikasi hasilnya sebelum dan sesudah status favorit berubah.

### Kenapa ini masalah

`FavoriteInteractor.isFavorite(id:)` meneruskan ke repository, dan `FakeRestaurantRepository` sudah menjawab dari `storedFavorites`. Tes yang ada hanya memeriksa `addFavorite`, `getFavorites`, dan `removeFavorite`. Perubahan status favorit belum dibaca lewat `isFavorite`.

### Yang diubah

Di tes yang sama, panggil `interactor.isFavorite(id:)` tiga kali:

1. Sebelum ditambah: `false`.
2. Setelah `addFavorite` berhasil: `true`.
3. Setelah `removeFavorite` berhasil: `false`.

Tidak ada perubahan produksi. `waitFor` yang sudah ada dipakai lagi.

### Yang dicek

`MejaKotaTests` lulus, termasuk `testAddThenReadThenRemove`.

### Status

Selesai. `testAddThenReadThenRemove` memeriksa `isFavorite`: `false` sebelum ditambah, `true` sesudahnya, dan `false` setelah dihapus.

## 8. Hapus kelas tes yang kosong

Sumber: komentar pada `final class MejaKotaTests` di `MejaKotaTests/MejaKotaTests.swift`.

> Class test ini belum memiliki test case. Kamu bisa mengisinya dengan pengujian yang bermakna atau menghapusnya jika tidak diperlukan.

### Kenapa ini masalah

`MejaKotaTests` adalah sisa template Xcode. Isinya hanya `XCTestCase` tanpa satu pun method `test`. Tes yang sudah bermakna ada di file sendiri: interactor beranda, pencarian, detail, favorit, dan locale favorit. Butir 3 menambah tes repository. Mengisi kelas kosong ini hanya akan menduplikasi tes itu.

### Yang diubah

Hapus `MejaKotaTests/MejaKotaTests.swift`. Folder tes tersinkron ke target, jadi file yang tertinggal tetap ikut terkompilasi. Tidak ada referensi nama file itu di proyek.

### Yang dicek

`MejaKotaTests` tetap lulus setelah file dihapus.

### Status

Selesai. `MejaKotaTests/MejaKotaTests.swift` dihapus. Tes yang bermakna tetap di file sendiri.

## 9. Jalankan aturan analyzer SwiftLint

Sumber: komentar pada `analyzer_rules` di `.swiftlint.yml`.

> Aturan di bagian ini tidak dijalankan oleh perintah lint biasa pada Run Script. Pelajari mode analyze SwiftLint agar aturan tersebut ikut memeriksa kode.

### Kenapa ini masalah

`unused_import` dan `unused_declaration` ada di `analyzer_rules`. SwiftLint 0.65 hanya menjalankan daftar itu lewat `swiftlint analyze`. Run Script target MejaKota sekarang memanggil `swiftlint lint --quiet`, dan fase itu berada sebelum Compile Sources. `lint` tidak membaca `analyzer_rules`.

`analyze` butuh log build bersih yang memuat perintah `swiftc`. Build inkremental tidak cukup. Log itu dibuat dengan `xcodebuild` di luar Run Script. Memanggil `xcodebuild` dari dalam skrip target MejaKota akan memulai build yang sama lagi.

### Yang diubah

`.swiftlint.yml` tetap. `included` sudah mencakup `MejaKota` dan `MejaKotaTests`.

Saat butir ini dikerjakan, bersihkan DerivedData untuk scheme ini, lalu jalankan build bersih dan analyze:

```bash
xcodebuild -project MejaKota.xcodeproj -scheme MejaKota \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  clean build > xcodebuild.log
swiftlint analyze --compiler-log-path xcodebuild.log
```

Perbaiki setiap `unused_import` dan `unused_declaration` yang dilaporkan. Hapus `xcodebuild.log` setelahnya. Berkas itu tidak masuk zip.

Run Script tetap `swiftlint lint` untuk aturan bawaan, dan tetap lanjut bila `swiftlint` tidak terpasang. Kalimat di `plan/dev/fase-3.md` yang hanya menulis `swiftlint lint` ditambah catatan bahwa `analyzer_rules` dicek lewat `swiftlint analyze` setelah build bersih.

### Yang dicek

Perintah `swiftlint analyze` selesai tanpa pelanggaran. Build simulator iPhone 16 tetap berhasil.

### Status

Selesai. `swiftlint analyze` dijalankan dari log `xcodebuild clean build`. Import dan field respons yang tidak dibaca sudah dihapus. Run Script tetap `swiftlint lint`.
