# Modularization

Catatan belajar dari modul 10 kelas Menjadi iOS Developer Expert. Isinya disusun ulang supaya alur latihan bisa diikuti tanpa membuka setiap artikel. Kuis modul (10.24) tidak dicatat.

Modul ini memecah aplikasi menjadi framework atau package yang berdiri sendiri, lalu merakitnya di aplikasi utama. Latihan kecil memakai CocoaPods. Studi kasus The Meals memakai Swift Package Manager.

| Kode | Artikel | Inti |
| --- | --- | --- |
| 10.1 | Pengantar | Modul kecil yang bisa dilepas, digabung, dan saling bicara lewat protocol |
| 10.2 | Dua pendekatan | Satu modul untuk semua model, atau satu modul untuk satu fitur |
| 10.3 | Kapan dipakai | Kecepatan, jumlah fitur, dan ukuran aplikasi |
| 10.4 | Framework dan static library | Perbedaan proses link, aset, dan pemakaian bersama |
| 10.5 | Framework dengan CocoaPods | Workspace `Modularization`, framework `Common` |
| 10.6 | Komunikasi antar framework | Aplikasi utama yang mengatur, dan circular dependency |
| 10.7 | Navigasi antar modul | `Cart` dan `Product` tidak saling impor |
| 10.8 | Aset | Gambar framework dibaca lewat `Bundle(identifier:)` |
| 10.9 | Gambar | `Common` menampung gambar, di-embed hanya di aplikasi utama |
| 10.10 | Font di aplikasi utama | `Fonts provided by application` |
| 10.11 | Font di framework | Font framework didaftarkan manual saat aplikasi jalan |
| 10.12 | Localization | String framework butuh bundle, bahasa tetap mengikuti aplikasi utama |
| 10.13 | Clean Architecture | Layer bicara lewat protocol |
| 10.14 | Use case generik | `UseCaseType`, presenter, dan injeksi dari aplikasi utama |
| 10.15 | Publikasi | Pod, Carthage, dan Swift Package Manager |
| 10.16 | Podfile | `Core.podspec`, tag, dan repo specs |
| 10.17 | Carthage | Scheme shared, lalu `Cartfile` |
| 10.18 | Swift Package Manager | `Package.swift` dan dependency rule |
| 10.19 | Studi kasus | The Meals dipecah menjadi Core, Category, Meal, dan aplikasi utama |
| 10.20 | Modul Core | Protocol generik untuk repository, data source, use case, presenter, mapper |
| 10.21 | Modul Category | Locale, remote, repository, domain, dan transformer |
| 10.22 | Refactor aplikasi utama | `Injection`, `GetListPresenter`, navigasi masih ditutup |
| 10.23 | Rangkuman | Keputusan desain dan tiga cara publikasi |
| 10.24 | Kuis | Ujian modul, tidak masuk catatan ini |

## Apa yang dipecah

Modularization memotong sistem menjadi komponen yang bisa dipisah dan digabung. Tiap komponen punya tugas sendiri dan berkomunikasi lewat protocol. Ilustrasi modul memakai robot yang bagian tubuhnya bisa lepas, lalu menyatu lagi dan tetap saling bicara.

Pada proyek e-commerce, fitur dipecah menjadi modul terpisah, bukan satu target yang memuat semuanya.

Keuntungan yang disebut modul:

- Modul bisa dipakai lagi di proyek lain.
- Tiap modul punya fungsi dan tanggung jawab yang jelas.
- Build lebih cepat daripada proyek monolitik. Modul adalah library. Xcode tidak membangun ulang modul yang kodenya tidak berubah.
- Kopling longgar, jadi pemeliharaan lebih mudah.
- Bentuk modul menjadi pola yang diikuti developer lain, sehingga kode antar orang lebih seragam.

Rangkuman menambahkan lima cara mengelompokkan modul: menurut fungsi, tingkat abstraksi, tingkat ketergantungan, kompleksitas, dan stabilitas. Dua pendekatan yang dilatih di artikel sebelumnya lebih sempit dari daftar itu.

## Dua pendekatan

Tim memilih pendekatan ini sebelum aplikasi ditulis. Keduanya sah. Pilihannya mengikuti kebutuhan.

**Satu modul untuk semua model.** Object model tinggal di satu modul. Modul fitur mengambil model dari sana. `Product` bisa langsung melihat `User`, dan sebaliknya. Kekurangannya: modul model membesar bersama jumlah fitur. Memakai modul Notifikasi di aplikasi lain ikut menyeret model yang tidak dibutuhkan.

**Satu modul untuk satu fitur.** Model ikut tinggal di modul fiturnya. Modul lebih mandiri. Notifikasi bisa diimpor sendiri. Kekurangannya: tidak ada tempat bersama untuk model, jadi modul notifikasi tidak melihat model di modul produk.

## Kapan tetap monolitik

Tiga pertanyaan di artikel 10.3:

1. Apakah selisih milidetik saat kode berjalan menjadi pertimbangan?
2. Apakah fiturnya sedikit?
3. Apakah ukuran aplikasi penting?

Alasan di artikel yang sama, dan di rangkuman, mengarah ke keputusan ini. Jawaban ya pada ketiganya berarti tetap monolitik.

- Modularization menambah berkas. Clean Architecture yang biasa menyertainya membuat eksekusi sedikit lebih lama. Kalau selisih waktu itu yang utama, bangun satu target.
- Aplikasi satu atau dua halaman tidak butuh seminggu untuk merancang sistem modul.
- Berkas aplikasi modular bisa lebih besar beberapa KB karena berkasnya lebih banyak.

Bila salah satu jawaban itu tidak, modul menyarankan arsitektur modular. Kalimat pembuka artikel 10.3 menulis "mempertimbangkan untuk menggunakan modularization" tepat sebelum alasan yang justru menjelaskan kapan modularization tidak dipakai. Yang konsisten dengan alasan dan rangkuman adalah aturan di atas.

## Framework dan static library

Xcode menawarkan Framework dan Static Library. Di bawahnya ada dua jenis library.

Kode yang di-build menjadi object file. Object file berisi kode mesin plus informasi untuk linker: konstanta, pemanggilan fungsi, dan sejenisnya. Linker menyatukan object file menjadi binary yang bisa dijalankan.

| | Static (`.a`) | Dynamic (`.dylib`) |
| --- | --- | --- |
| Linking | Disalin ke dalam executable | Dibagi dan di-load saat runtime |
| Ukuran binary | Lebih besar | Lebih kecil |
| Membuka aplikasi | Lebih lama, karena lebih banyak data masuk memori | Lebih cepat |
| Memanggil fungsi | Lebih cepat | Lebih lambat dari static |
| Pemakaian ulang | Di-link ke tiap binary | Bisa dipakai banyak aplikasi |
| Isi | Kode saja | Kode dan aset: xib, font, gambar |

Framework (`.framework`) adalah bundle yang membungkus dynamic library, header, dan aset dalam satu paket. Sistem me-load-nya saat dibutuhkan. Bila memungkinkan, satu salinan framework dipakai bersama.

Rangkuman menambahkan perbedaan pemakaian: framework cocok sebagai fasilitas yang dipakai aplikasi lain; static library cocok mengelompokkan kode yang sering dipakai di satu proyek. Framework cukup direferensikan. Static library dikompilasi kembali di proyek pemakai. Framework boleh bergantung pada framework lain. Static library pada perbandingan itu tidak punya dependensi. Framework juga punya versioning yang lebih rapi.

## Latihan pertama: Common lewat CocoaPods

Artikel latihan mencatat CocoaPods sudah discontinue. Banyak perusahaan masih memakainya, jadi langkahnya tetap diajarkan. Pengganti yang ditunjuk modul adalah Swift Package Manager, dipakai lagi di studi kasus Modul Core.

Hasil tiap langkah ada di [a209-ios-expert-modularization](https://github.com/dicodingacademy/a209-ios-expert-modularization). Cabang pertama: `01-membuat-framework-dengan-cocoapods`.

Urutan latihan:

1. Pasang CocoaPods bila belum ada: `sudo gem install cocoapods`.
2. Buat app iOS bernama `App`, interface SwiftUI, bahasa Swift. Simpan di folder `SimpleModularization`.
3. Buat project Framework bernama `Common` di folder yang sama. Pada Add to, pilih Don't add to any project or workspace.
4. Tutup Xcode. Di direktori `App`, jalankan `pod init`.
5. Isi `Podfile`, lalu `pod install`. Buka `Modularization.xcworkspace`, bukan `.xcodeproj`.

```ruby
platform :ios, '16.0'

use_frameworks!
workspace 'Modularization'

target 'App' do
end

target 'Common' do
  project '../Common/Common'
end
```

`platform` harus tanpa tanda pagar, dan versinya mengikuti deployment target framework. `use_frameworks!` menyuruh CocoaPods memakai framework, bukan static library. Baris `workspace` membuat workspace bersama.

Di `Common`, tambah `Hello.swift`. Anggota yang dipakai aplikasi lain harus `public`.

```swift
import Foundation

public var hello: String {
    "Hello from Common"
}
```

Di target `App`, tab General, Frameworks, Libraries, and Embedded Content, tambah `Common`. Build dulu, baru pakai.

```swift
import SwiftUI
import Common

struct ContentView: View {
    var body: some View {
        Text(hello)
            .padding()
    }
}
```

## Siapa yang boleh memanggil siapa

Beberapa framework boleh saling bicara. Contohnya keranjang yang itemnya membuka detail produk. Dua desain sama-sama bisa jalan.

1. Modul Cart mengimpor modul Produk.
2. Aplikasi utama yang memasang hubungan keduanya.

Desain pertama sah bila memang direncanakan dan tidak ada jalan yang lebih hemat. Desain kedua membuat Cart dan Produk tetap berdiri sendiri. Modul menyarankan desain kedua lebih dulu, karena lebih mudah dipelihara.

Bahayanya ada bila setiap modul mengimpor modul lain. Dari luar aplikasi terlihat modular. Di dalam, bentuknya monolitik. Memakai modul Order di proyek lain ikut menarik Pembayaran, Produk, dan Review.

**Circular dependency** terjadi bila dua modul atau lebih saling membutuhkan agar bisa jalan. Modul menyebutnya anti-pattern. Perubahan kecil di satu modul merembet menjadi error kompilasi di modul lain, rekursi tanpa ujung, atau kebocoran memori bila keduanya menyimpan strong reference.

Kasus latihannya: detail produk punya tombol Add to Cart, dan item di cart membuka detail produk. Keduanya saling butuh. Pencegahannya adalah desain kedua. Aplikasi utama yang membuat kedua layar dan yang memutuskan perpindahannya.

```swift
public class Cart {
    public init(product: Product) {}
}

public class Product {
    public init(cart: Cart) {}
}
```

Bentuk di atas tidak bisa disusun tanpa salah satu sudah ada. Itu contoh siklus yang dihindari.

## Navigasi: Cart dan Product

Latihan menambah framework `Cart` dan `Product` dengan cara yang sama seperti `Common`, lalu menambah target di `Podfile`. Sesudah `Podfile` disimpan, jalankan `pod update`. Kedua framework ditambahkan ke target `App`.

Cabang hasil: `02-navigasi-antar-modul`.

Layar modul tidak mengenal layar modul lain. Ia hanya menerima closure yang mengembalikan layar tujuan. Aplikasi utama yang mengisi closure itu.

```swift
public struct CartView<Destination: View>: View {
    let action: () -> Destination

    public init(action: @escaping () -> Destination) {
        self.action = action
    }

    public var body: some View {
        VStack {
            NavigationLink(destination: self.action()) {
                Text("Open Product Detail")
            }
        }
        .navigationBarTitle("Cart")
    }
}
```

`ProductView` berbentuk sama, dengan teks "Open Cart". `ProductDetailView` hanya menampilkan teks dan tidak menerima tujuan.

Perakitan ada di `ContentView` aplikasi utama, sesudah `import Cart` dan `import Product`.

```swift
NavigationStack {
    VStack {
        NavigationLink(
            destination: ProductView(action: {
                CartView(action: { ProductDetailView() })
            })
        ) {
            Text("Open Product")
        }
    }
    .navigationBarTitle("Modular")
}
```

`Product` tidak mengimpor `Cart`. `Cart` tidak mengimpor `Product`. Memindahkan modul Product ke aplikasi lain cukup dengan mengimpor modul itu dan mengisi closure tujuan yang baru.

## Gambar, font, dan localization

Di aplikasi utama, `Image("Dicoding")` adalah bentuk pendek dari `Image("Dicoding", bundle: Bundle.main)`. Framework tidak memakai bundle utama, jadi bundle-nya disebut eksplisit.

```swift
Image("Dicoding", bundle: Bundle(identifier: "com.dicoding.academy.Common"))
```

Identifier itu harus sama dengan Bundle Identifier di Signing & Capabilities framework. Artikel pengantar memakai contoh `com.dicoding.Common`. Artikel latihan memakai `com.dicoding.academy.Common`. Yang berlaku adalah identifier framework yang benar-benar dibuat, bukan salah satu string itu secara hafalan.

`Common` pada latihan ini adalah modul dasar: ikon dan utilitas yang dipakai banyak modul. Cart dan Product mengimpor `Common`.

Aturan embed:

- Framework yang diimpor aplikasi utama memakai Embed & Sign.
- Framework yang diimpor framework lain memakai Do Not Embed, bila framework itu sudah di-embed aplikasi utama. Pilihan Embed & Sign di tingkat framework membuat code signing error saat unggah ke App Store.

Gambar `Dicoding` ditaruh di Asset Catalog framework `Common`. Tanpa parameter bundle, `Image` mencari di aplikasi utama dan gambar tidak muncul. Bila gambar yang sama juga ada di aset aplikasi utama, pemanggilan tanpa bundle dari dalam framework tetap menemukan gambar itu. Framework yang sudah bergabung bisa membaca resource aplikasi utama: aset, localization, Info.plist, dan font.

Yang tinggal di aplikasi utama: logo aplikasi, font aplikasi, dan informasi akses API seperti client id, client secret, dan endpoint. Yang tinggal di framework: ikon yang dipakai banyak halaman, ikon yang hanya dipakai satu framework, dan localization milik framework itu. Tujuannya supaya framework tidak membawa aset yang tidak terpakai.

Cabang gambar: `03-mengakses-gambar`.

### Font di aplikasi utama

Font Quicksand diunduh, disalin ke folder `Fonts` di target `App` dengan Copy items if needed, lalu Target Membership diaktifkan. Di Info target, tambah key `Fonts provided by application` dan isi nama berkas beserta ekstensinya. Di Xcode 13 ke bawah, key yang sama ada di `Info.plist`.

```swift
Text("Hi, i'm using Quicksand as Font")
    .font(.custom("Quicksand-Regular", size: 20))
```

Nama yang diberikan ke `.custom` adalah nama font, dan harus sama dengan yang terdaftar. Cabang: `04-menambahkan-font-khusus`.

### Font di dalam framework

Font kedua, pada latihan Sunny Spells, ditaruh di folder `Fonts` milik `Common`, Target Membership-nya diaktifkan, dan key font yang sama ditambahkan di Info `Common`.

Menulis `.custom("SunnySpells-Regular", size: 20)` saja belum mengubah tampilan. Font framework tidak ikut terdaftar seperti font aplikasi utama. Aplikasi mendaftarkannya saat jalan, lewat bundle framework.

Nama berkas dan nama font berbeda. Latihan memakai berkas `SunnyspellsRegular-MV9ze.otf`, sedangkan `.custom` memakai `SunnySpells-Regular`.

```swift
extension UIFont {
    static func loadFonts() {
        let bundle = Bundle(identifier: "com.dicoding.academy.Common")
        guard
            let url = bundle?.url(forResource: "SunnyspellsRegular-MV9ze", withExtension: "otf"),
            let data = try? Data(contentsOf: url) as CFData,
            let provider = CGDataProvider(data: data),
            let font = CGFont(provider)
        else {
            return
        }
        CTFontManagerRegisterGraphicsFont(font, nil)
    }
}
```

Pada lifecycle SwiftUI, `UIFont.loadFonts()` dipanggil di `init` tipe `@main`. Pada lifecycle UIKit, pemanggilan yang sama ada di `scene(_:willConnectTo:options:)`. Sesudah terdaftar, `.custom` bisa dipakai dari framework maupun dari `ContentView`. Cabang: `05-mengakses-font-di-modularization`.

### Localization

Latihan menambah English, Indonesian, dan Japanese pada project Product, lalu membuat `Localizable.strings` dan mencentang ketiga bahasa di inspector serta Target Membership.

```text
"product_title" = "Product";
"product_title" = "Produk";
```

`navigationBarTitle("product_title")` menampilkan key-nya, karena iOS mengambil string dari bundle utama. String framework dibaca lewat bundle framework. Helper-nya ditaruh di `Common`.

```swift
extension String {
    public func localized(identifier: String) -> String {
        let bundle = Bundle(identifier: identifier) ?? .main
        return bundle.localizedString(forKey: self, value: nil, table: nil)
    }
}
```

```swift
.navigationBarTitle("product_title".localized(identifier: "com.dicoding.academy.Product"))
```

Bila identifier tidak ketemu, fungsi jatuh ke bundle aplikasi utama. Karena itu aplikasi utama juga harus mengaktifkan bahasa yang sama dan punya `Localizable.strings`. Framework mengikuti bahasa aplikasi utama. Ganti bahasa lewat Edit Scheme, App Language dan App Region. Centang Localization Debugging bila perlu memastikan bahasa yang dipakai.

String yang hanya milik satu fitur, misalnya nama dan ukuran produk, tinggal di modul fitur. String umum seperti ok, cancel, dan confirm tinggal di aplikasi utama.

Rangkuman menyebut `Text(verbatim: "dummy")` untuk teks yang sengaja tidak dilokalkan.

Kesimpulan latihan aset: di framework, lokasi bundle harus ditulis eksplisit. Cabang localization: `06-menambahkan-localization`.

## Clean Architecture di dalam modul

Komunikasi antar layer mengikuti kontrak. UI ke presenter, presenter ke domain, dan domain ke data tidak mengetahui kelas implementasi di seberangnya. Implementasi bisa diganti tanpa mengubah seluruh rantai. Modul Core menyimpan basis yang dipakai framework lain.

Latihan menambah framework `Core`, target Podfile yang sama seperti Common, lalu `pod install`. Cart dan Product mengimpor Core dengan Do Not Embed.

```swift
public protocol UseCaseType {
    associatedtype Request
    associatedtype Response

    func execute(request: Request) -> Response
}
```

Use case di modul Product hanya contoh bisnis: satu membalik string, satu mengubahnya menjadi huruf besar.

```swift
public struct GetProductUseCase: UseCaseType {
    public typealias Request = String
    public typealias Response = String

    public init() {}

    public func execute(request: Request) -> Response {
        String(request.reversed())
    }
}
```

Presenter tidak memilih use case tertentu. Ia hanya memegang tipe yang menaati `UseCaseType`, dengan `Request` dan `Response` yang sama.

```swift
public struct GetProductPresenter<Request, Response, UseCase: UseCaseType>
where UseCase.Request == Request, UseCase.Response == Response {
    private let useCase: UseCase

    public init(useCase: UseCase) {
        self.useCase = useCase
    }

    func execute(request: Request) -> Response {
        useCase.execute(request: request)
    }
}
```

`ProductView` pada akhir latihan menerima presenter dari luar. `where` mengunci use case ini pada `String` masuk dan `String` keluar.

```swift
public struct ProductView<Destination: View, UseCase: UseCaseType>: View
where UseCase.Request == String, UseCase.Response == String {
    let action: () -> Destination
    let presenter: GetProductPresenter<String, String, UseCase>

    public init(
        presenter: GetProductPresenter<String, String, UseCase>,
        action: @escaping () -> Destination
    ) {
        self.action = action
        self.presenter = presenter
    }
}
```

`ContentView` yang membuat presenternya.

```swift
extension ContentView {
    var getProductPresenter: GetProductPresenter<String, String, GetProductUseCase> {
        GetProductPresenter(useCase: GetProductUseCase())
    }
}
```

Ganti `GetProductUseCase` dengan use case lain tidak mengubah `ProductView` dan tidak mengubah presenter. Bila `ProductView` sudah dipublikasikan sebagai modul, perubahan business logic tidak memaksa build ulang dan publikasi ulang modul itu. Cabang: `07-clean-architecture-dalam-modularization`.

## Mempublikasikan modul

Modul lokal hanya terlihat di satu mesin. Modul di Git bisa dipakai orang lain, dan versinya bisa dikembalikan bila rilis baru rusak. Tiga caranya berbeda. Modul menyarankan satu dependency manager untuk seluruh proyek. Jangan mencampur Pod, Carthage, dan Swift Package Manager.

Tag Git harus mengikuti [semantic versioning](https://semver.org): `1.0.0` berarti major, minor, lalu patch.

### CocoaPods

Pindahkan folder `Core` keluar dari aplikasi, `pod init` di dalamnya, sesuaikan deployment target, `pod install`, dan buka `Core.xcworkspace`. Buat dua repository publik: satu untuk kode, satu untuk podspec. Repo podspec wajib punya minimal satu commit. Centang Add a README file saat membuatnya.

`pod spec create Core` menghasilkan `Core.podspec`. Isi minimum yang dilatih:

- `s.platform`, `s.ios.deployment_target`, `s.name`, `s.summary`, `s.requires_arc`
- `s.version`, sama dengan tag yang akan di-push
- `s.license` menunjuk berkas `LICENSE`. Latihan memakai MIT. Tiap pod wajib punya berkas ini.
- `s.author`, `s.homepage`
- `s.source` berupa URL Git dan tag `#{s.version}`
- `s.framework`, pada latihan `UIKit`
- `s.source_files = "Core/**/*.{swift}"`
- resource dan `s.dependency` dikomentari bila tidak dipakai
- `s.swift_version`

Artikel contoh memakai repo Dicoding dan nama penulis Gilang Ramadhan. Pada latihan sendiri, nama, email, dan URL diganti milik repository sendiri.

Unggah kode, buat tag yang sama dengan `s.version`, lalu push tag.

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git tag 1.0.0
git remote add origin <url-repository-kode>
git push -u origin main --tags
```

Podspec dihubungkan ke repo specs, lalu didorong.

```bash
pod repo add <nama-folder-specs> <url-repository-podspec>
pod spec lint
pod repo push <nama-folder-specs> Core.podspec
```

`pod repo add` menyalin referensi ke `~/.cocoapods`. Nama folder yang bentrok diganti, atau folder lama dihapus dari direktori itu. `--allow-warnings` pada artikel dipakai saat LICENSE belum terbaca. `pod spec lint` memeriksa podspec sebelum push.

Di `Podfile` aplikasi, tambah source specs dan ganti framework Core lokal dengan pod.

```ruby
platform :ios, '16.0'

source 'https://github.com/dicodingacademy/Modularization-CorePodSpecs-Module'

use_frameworks!
workspace 'Modularization'

target 'Cart' do
  project '../Cart/Cart'
  pod 'Core'
end

target 'Product' do
  project '../Product/Product'
  pod 'Core'
end
```

Hapus referensi project Core lokal dan folder Pods-Core, lalu `pod update`. Jump to Definition pada `import Core` harus membuka salinan di Pods. Orang lain cukup menerima URL specs itu.

Repo contoh: [Modularization-Core-Module](https://github.com/dicodingacademy/Modularization-Core-Module) dan [Modularization-CorePodSpecs-Module](https://github.com/dicodingacademy/Modularization-CorePodSpecs-Module). Cabang latihan: `08-mengunggah-modul-ke-github-melalui-podfile`.

### Carthage

Carthage juga mengambil library dari Git. Pasang dengan `brew install carthage`. Scheme Core harus shared. Cara artikel sama seperti scheme Codemagic: buka Manage Schemes, lepas centang Shared, pasang lagi.

Saat artikel ditulis, build Carthage di Xcode 12 gagal pada langkah lipo karena arsitektur arm terduplikasi. Artikel menyertakan `carthage.sh` yang mengisi `EXCLUDED_ARCHS` untuk slice simulator, lalu `chmod +x carthage.sh` dan `./carthage.sh build --no-skip-current`. Jalan cadangan di artikel: `touch Cartfile` lalu `carthage build --platform iOS`. Cartfile kosong karena Core tidak bergantung pada library lain. Hasil build ada di folder `Carthage`.

Push mengikuti pola yang sama, termasuk `git tag 1.0.0` dan push `--tags`. LICENSE MIT ikut ada. Pemakaiannya: taruh URL repository di `Cartfile`, ikuti cara instalasi library di modul Clean Code, lalu salin `Core.framework` ke modul yang membutuhkan, misalnya App dan Product.

Repo contoh: [Modularization-Core-Carthage](https://github.com/dicodingacademy/Modularization-Core-Carthage). Cabang: `09-mengunggah-modul-ke-github-melalui-carthage`.

### Swift Package Manager

SPM adalah pengelola bawaan Apple sejak Xcode 11. Tidak perlu aplikasi tambahan. Sebuah package berisi kode dan `Package.swift`.

File, New, Swift Package, nama `CorePackage`. `README.md` menjelaskan pemakaian. `Package.swift` adalah padanan podspec. Bila tidak ada library lain, `dependencies` dibiarkan kosong. Bila ada, tambah `.package`. Platform membatasi sistem yang didukung.

```swift
let package = Package(
    name: "CorePackage",
    platforms: [.iOS(.v16)]
)
```

Salin isi `Domain/UseCase` dari framework Core ke `Sources/CorePackage`. Hapus `CorePackage.swift` bawaan. Hapus `CorePackageTests.swift` bila build gagal karenanya. Buat repository dengan LICENSE MIT, push, tag `1.0.0`, push tag.

Di aplikasi, hapus target Core dari `Podfile`, jalankan `pod update`, lalu tambah package lewat Project, Package Dependencies. URL contoh artikel adalah [Modularization-Core-package](https://github.com/dicodingacademy/Modularization-Core-package). Dependency rule pada latihan: Up to Next Major Version, mulai `1.0.0`. Ulangi untuk Cart dan Product.

Nama modul berubah dari `Core` menjadi `CorePackage`. Berkas yang disesuaikan: `GetOtherProductUseCase.swift`, `ProductView.swift`, dan `GetProductPresenter.swift`. Hapus juga tautan framework Core lama di Product dan Cart sebelum menjalankan project.

Cabang: `10-mengunggah-modul-ke-github-melalui-spm`.

## Studi kasus The Meals

Fitur yang sudah ditambahkan sebelum modularization:

- Pencarian makanan, lalu detail.
- Favorite, termasuk menghapus item.
- Daftar makanan di dalam detail kategori, digulir mendatar, lalu detail makanan.
- Detail makanan yang dibuka dari favorite, detail kategori, dan pencarian.

Sumbernya branch `006-menambahkan-fitur` di [a209-ios-expert-project](https://github.com/dicodingacademy/a209-ios-expert-project/tree/006-menambahkan-fitur).

```bash
git clone https://github.com/dicodingacademy/a209-ios-expert-project.git
git pull --all
git checkout 006-menambahkan-fitur
git checkout -b 007-modularization
```

Bentuk yang dituju:

| Bagian | Isi |
| --- | --- |
| Core | Protocol dan kelas generik untuk data, domain, dan presentation. Dipakai banyak modul. |
| Category dan Meal | Kode fitur masing-masing, dengan data, domain, dan presentation sendiri. |
| Aplikasi utama | Merakit modul dan mengatur perpindahan layar. |

Latihan yang ditulis hanya sampai Core dan Category. Meal serta Favorite diserahkan sebagai tantangan.

### Package Core

Package dibuat di folder `Module`, di luar project TheMealApp, lewat File, New, Package. Aplikasi menambahkannya dengan Add Local. Tutup dan buka Xcode bila package belum terlihat.

`Package.swift` memakai iOS 16 dan macOS 13, serta Realm dari branch `master` seperti yang tertulis di artikel. Pin versi lebih aman pada proyek sungguhan karena branch itu terus bergerak. Artikel memakai branch.

Protocol generiknya memakai Combine. `Request` boleh `nil` karena beberapa layar tidak mengirim parameter.

```swift
public protocol Repository {
    associatedtype Request
    associatedtype Response

    func execute(request: Request?) -> AnyPublisher<Response, Error>
}
```

`DataSource` berbentuk sama dan menggantikan remote data source di aplikasi utama. `LocaleDataSource` memecah kerja Realm menjadi `list`, `add`, `get`, dan `update`. `UseCase` berbentuk sama dengan `Repository` dan menggantikan Home, Detail, Favorite, Meal, dan Search use case.

`Interactor` adalah use case generik. Ia hanya meneruskan `request` ke repository. Satu kelas ini menggantikan interactor per fitur di aplikasi utama.

`GetListPresenter` menggantikan presenter daftar. Perbedaannya di aplikasi lama hanya use case dan model. `linkBuilder` dibuang. Navigasi menjadi tugas aplikasi utama.

State yang dipublikasikan: `list`, `errorMessage`, `isLoading`, `isError`. `getList` menyalakan loading, menjalankan use case, menerima nilai di main run loop, lalu mengisi `list` atau error.

`Mapper` mengubah response menjadi entity, lalu entity menjadi domain.

```swift
public protocol Mapper {
    associatedtype Response
    associatedtype Entity
    associatedtype Domain

    func transformResponseToEntity(response: Response) -> Entity
    func transformEntityToDomain(entity: Entity) -> Domain
}
```

`URLError` dan `DatabaseError` disalin dari aplikasi utama dan dijadikan `public`. Extension `Results.toArray` ikut pindah. Hapus `Core.swift` bawaan package. Modul Core pada titik ini hanya protocol dan utilitas, tanpa algoritma fitur.

### Package Category

Package lokal kedua, bergantung pada Realm, Alamofire `5.2.0` ke atas dalam batas major yang sama, dan Core lewat path `../Core`.

Entity Realm dinamai `CategoryModuleEntity` supaya tidak bentrok dengan entity lama. Kelas dan primary key-nya `public`. Isinya `id`, `title`, `image`, dan `desc`.

`GetCategoriesLocaleDataSource` mengisi `list` dan `add`. `list` membaca Realm dan mengurutkan `title`. `add` menulis dengan `update: .all`. `get` dan `update` pada latihan hanya `fatalError()`, karena daftar kategori tidak memakainya. Pada modul sungguhan, keduanya lebih aman mengembalikan publisher yang gagal daripada menjatuhkan proses.

`GetCategoriesRemoteDataSource` menyimpan endpoint sebagai string, meminta `CategoriesResponse` lewat Alamofire, dan mengembalikan `[CategoryResponse]`. Ini adalah `getCategories()` yang dilepas dari remote data source aplikasi utama.

`GetCategoriesRepository` menerima locale, remote, dan mapper. Kontrak `where` mengunci tipe: entity kategori, response array, dan domain `[CategoryDomainModel]`. `execute` membaca locale. Bila kosong, ia mengambil remote, mengubah response menjadi entity, menyimpan, membaca lagi, lalu mengubah entity menjadi domain. Bila locale sudah terisi, ia langsung mengubah entity menjadi domain. Mapper dikirim lewat konstruktor, jadi perubahan bentuk model tidak mengharuskan mengubah kelas repository.

`CategoryDomainModel` adalah `Equatable` dan `Identifiable`, dengan `id`, `title`, `image`, dan `description`. Use case dan presenter tidak ditambah. Fitur ini memakai `Interactor` dan `GetListPresenter` dari Core.

`CategoryTransformer` mengisi entity dari response. Field kosong menjadi string kosong untuk id, dan `"Unknow"` untuk title, image, serta description, mengikuti artikel. Entity kembali menjadi domain lewat `desc` ke `description`.

### Aplikasi utama

Core dan Category ditambahkan ke Frameworks, Libraries, and Embedded Content.

`Injection.provideCategory` merakit locale, remote, mapper, repository, lalu mengembalikan `Interactor` sebagai `UseCase`. Endpoint tetap `Endpoints.Gets.categories.url`. Realm di artikel dibuat sekali di luar fungsi dan di-force-unwrap.

`TheMealsAppApp` membuat `GetListPresenter(useCase: categoryUseCase)`. Favorite dan search masih memakai injection lama.

`ContentView` dan `HomeView` mengganti `HomePresenter` dengan presenter generik itu. `categories` menjadi `list`. `getCategories()` menjadi `getList(request: nil)`. `CategoryRow` memakai `CategoryDomainModel`.

`NavigationLink` di `HomeView` dikomentari. `linkBuilder` lama memakai `CategoryModel`, sedangkan baris sekarang memakai domain model modul. Navigasi dinyalakan lagi setelah Meal dan Favorite ikut pindah, dan response, entity, serta domain lama terhapus dari aplikasi utama.

Sebelum run, hapus aplikasi dari simulator. Skema Realm yang berubah membuat peluncuran gagal bila data lama masih ada.

Satu aturan saat memindahkan kelas: yang dipakai modul lain atau aplikasi utama diubah dari `internal` menjadi `public`.

Hasil yang dipublikasikan: [007-menerapkan-modularization](https://github.com/dicodingacademy/a209-ios-expert-project/tree/007-menerapkan-modularization).

## Yang dibawa dari rangkuman

- Modul adalah bagian terpisah dan terstandar dari satu sistem.
- Dua pendekatan latihan: satu modul menampung semua model, atau satu modul menampung satu fitur.
- Framework dan static library berbeda pada isi paket, cara link, dependensi, dan versioning.
- Circular dependency membuat modul tidak bisa disusun karena masing-masing menunggu yang lain.
- Gambar modul lain dipanggil dengan `Bundle(identifier:)`.
- Modul dipublikasikan lewat CocoaPods, Carthage, atau Swift Package Manager, lalu dipakai seperti library lain.
- Gambar arsitektur dulu, diskusikan dengan developer yang akan mengerjakannya, baru tulis kode. Arsitektur yang keliru membuat aplikasi lebih sulit dikembangkan daripada proyek monolitik.

Bacaan yang ditunjuk rangkuman: penjelasan framework Apple, entri circular dependency di Wikipedia, artikel Josh Tastic tentang framework dan library di Swift, tutorial CocoaPod Ray Wenderlich, dan tutorial Swift Package di AppCoda.

Meja Kota sudah memisahkan domain, data, dan presentation di dalam satu target. Bentuk `Repository`, interactor, dan presenter pada studi kasus ini adalah bentuk yang sama, dipindah ke package terpisah. Pemisahan itu belum dibuat di project Meja Kota.
