# Konteks kelas Dicoding: Menjadi iOS Developer Expert

Catatan ini untuk AI agent yang membantu belajar kelas **Menjadi iOS Developer Expert** (academy `209`) di Dicoding. Isinya mengikuti materi dan pilihan jawaban kelas, bukan opini umum di luar modul. Jika materi kelas bertentangan dengan praktik industri yang lebih baru, ikuti materi kelas saat menjawab kuis.

Bahasa kuis: Indonesia. Contoh kode: Swift.

Yang sudah dipelajari penuh: modul **Reactive Programming 5.1–5.22** dan **Dependency Injection 6.1–6.13**.
Yang hanya diketahui dari soal kuis (bukan teks modul penuh): Clean Code, Design Pattern, Architecture Pattern.
Yang belum dibaca: kuis 5.23, kuis Dependency Injection 6.14 (`tutorials/29750`), dan modul setelah Dependency Injection.

Progress saat catatan Reactive Programming dibuat: kelas 64/126 modul (50%), halaman Kuis Reactive Programming (`tutorials/29745`).
Saat catatan Dependency Injection ditambahkan, sidebar kelas menunjukkan 78/126 modul (61%) dan bagian DI 13/14. Halaman terakhir yang dipakai untuk catatan ini: Rangkuman Dependency Injection (`tutorials/29700`).

## ID tutorial Reactive Programming

| Modul | ID |
|---|---|
| 5.1 Pengenalan Reactive Programming | 11437 |
| 5.2 Data Stream | 11440 |
| 5.3 Transformasi Data | 11442 |
| 5.4 Library Reactive di iOS | 11452 |
| 5.5 RxSwift | 11457 |
| 5.6 RxSwift: Konsep Dasar | 11462 |
| 5.7 RxSwift: Multi-Threading dengan Schedulers | 11465 |
| 5.8 RxSwift: Disposable | 11470 |
| 5.9 RxSwift: Subject | 11472 |
| 5.10 RxSwift: Continuations dengan Flatmap | 11477 |
| 5.11 Combine Framework | 11490 |
| 5.12 Combine: Konsep Dasar | 11492 |
| 5.13 Combine: Schedulers dan Thread Handling Operator | 11497 |
| 5.14 Combine: Cancellable | 11502 |
| 5.15 Combine: Subject | 11507 |
| 5.16 Combine: Continuations dengan Flatmap | 11512 |
| 5.17 Perbedaan RxSwift dengan Combine | 11602 |
| 5.18 Latihan RxSwift | 11480 |
| 5.19 Latihan Combine | 11517 |
| 5.20 Studi Kasus: Mengganti Callback dengan RxSwift | 11487 |
| 5.21 Studi Kasus: Mengganti Callback dengan Combine | 11527 |
| 5.22 Rangkuman Reactive Programming | 29695 |
| 5.23 Kuis Reactive Programming | 29745 |

## Jawaban kuis yang sudah dikerjakan

Simpan jawaban ini persis seperti opsi di kelas.

1. Masalah kode yang makin rumit, banyak error, dan merusak pengalaman pengguna. Yang dilakukan: **menerapkan clean code sedini mungkin dan pengujian sebelum aplikasi digunakan**. Bukan komentar di setiap baris, bukan tes setelah pengguna memakai aplikasi, bukan sekadar menyimpan kode di GitHub.
2. Penulisan yang mengikuti style guide Swift: `func move(from start: Point, to end: Point) { ... }`. Bukan `if (meals.count>0){...}` (tanda kurung dan spasi salah), bukan `var name: String = "Gilang"` (tipe redundan; cukup `var name = "Gilang"`), bukan `fun` (itu bukan kata kunci Swift; yang benar `func`, dan `-> Void` tidak perlu ditulis).
3. Tool untuk menambah dependency di project Xcode, **kecuali GitHub**. Yang benar adalah Swift Package Manager, Carthage, dan CocoaPods. GitHub hanya tempat menyimpan kode.
4. Library untuk memandu code convention, **kecuali Linter**. Linter adalah istilah umum. Library-nya SwiftFormat, Tailor, dan SwiftLint.
5. Design pattern adalah **sekumpulan solusi untuk masalah yang umum dalam pengembangan perangkat lunak**. Bukan tata cara wajib, bukan desain visual, bukan bahasa pemrograman.
6. Tiga bagian penting Builder Pattern: **product, builder, director**. Yang bukan: **subject** (itu bagian Observer).
7. Facade menyederhanakan interaksi dengan **menyediakan antarmuka tunggal** ke komponen yang lebih kompleks. Bukan menghapus komponen, dan bukan menambah kompleksitas.
8. Library/framework untuk Observer Pattern di iOS menurut kelas: **RxSwift**. Bukan Redux, Dagger2, atau Core Data.
9. Pembagian design pattern: **Creational, Structural, Behavioral**. Yang bukan: **Model View Controller**. MVC adalah architectural pattern.
10. Library studi kasus untuk menguji Clean Architecture: **Alamofire dan Realm**. Bukan pasangan RxSwift+Combine, Clean Swift+SwiftLint, atau CocoaPods+SPM.
11. Manfaat Clean Architecture: **mempermudah manajemen kode dan meningkatkan fleksibilitas**. Bukan memudahkan pengguna, menyederhanakan UI, atau mempercepat program.
12. Di MVC, komponen yang mengelola data aplikasi: **Model**.
13. Contoh dependency rule: **melakukan mapping model entity menjadi model baru untuk presentation layer**. Yang melanggar: memanggil API di presentation layer, memakai entity langsung di presentation layer, memanggil database di presentation layer.
14. Layer yang mengatur interaksi pengguna di Clean Architecture: **Presentation Layer**.

## Clean Code, style, dan tooling

- Clean code diterapkan sejak awal, lalu aplikasi diuji sebelum dipakai pengguna.
- Style guide yang dipakai konteks iOS adalah Swift API Design Guidelines. Nama fungsi dibaca seperti kalimat (`move(from:to:)`). Kondisi `if` tidak memakai tanda kurung. Operator dan `{` diberi spasi. Tipe yang sudah jelas dari literal tidak ditulis ulang. Kata kunci fungsi adalah `func`. Return `Void` dihilangkan.
- Dependency manager Xcode: Swift Package Manager, Carthage, CocoaPods.
- Tool code convention: SwiftLint, SwiftFormat, Tailor. "Linter" bukan nama library.

## Design pattern

- Design pattern adalah kumpulan solusi untuk masalah umum, bukan aturan wajib.
- Tiga kelompok GoF: Creational, Structural, Behavioral.
- Builder: product, builder, director.
- Facade: satu antarmuka yang menyederhanakan komponen kompleks di belakangnya.
- Observer: subject dan observer. Di iOS, contoh library kelas adalah RxSwift.
- MVC adalah architectural pattern. Model mengelola data, View menampilkan UI, Controller menghubungkan keduanya.

## Architecture pattern

- Manfaat Clean Architecture menurut kelas: manajemen kode lebih mudah dan fleksibilitas naik.
- Studi kasus Clean Architecture memakai Alamofire (remote/API) dan Realm (database lokal). Business logic tidak bergantung pada keduanya.
- Dependency rule: presentation tidak memakai entity, tidak memanggil API, dan tidak mengakses database secara langsung. Entity dipetakan dulu menjadi model khusus presentation.
- Layer interaksi pengguna: Presentation. Domain berisi business logic. Data mengurus sumber data.

## Reactive Programming 5.1–5.4

### Definisi yang dipakai kelas

Ada dua rumusan. Keduanya muncul di modul.

- Sederhana: Reactive Programming adalah pemrograman yang berfokus pada **asynchronous data stream**.
- Rangkuman 5.22: teknik saat sistem memantau variabel dan mengubah perilakunya ketika variabel itu berubah. Dipakai agar aplikasi responsif.

Asynchronous menjalankan proses bersamaan sehingga UI tetap responsif dan tidak freeze. Synchronous menjalankan proses berurutan; pengguna menunggu proses selesai dan layar bisa freeze. Implementasi asynchronous di iOS memakai thread berbeda (multi-threading), lewat GCD atau async/await. Kelas merujuk materi Concurrency di kelas Belajar Fundamental Aplikasi iOS.

### Manfaat dan contoh kasus

Contoh: mendeteksi double-tap, search setelah selesai mengetik, validasi email ke server secara real-time, validasi dan konfirmasi password, mengaktifkan tombol Register saat form valid, menyimpan draft chat seperti Telegram/WhatsApp, chaining request (data A selesai lalu data B), menghilangkan callback pada proses asynchronous, mengolah data API (urutkan dan saring).

Tiga manfaat yang diringkas kelas:

- menyelesaikan masalah real-time UX yang kompleks
- proses asynchronous tanpa callback di mana-mana
- mengolah data dengan mudah

### Data stream

Data stream adalah kumpulan data yang dikirim berurutan berdasarkan waktu. Kelas menyebutnya array yang punya dimensi waktu. Array biasa memberi semua data sekaligus. Data stream diambil satu per satu mengikuti waktu. Jargon kelas: **everything can be a stream**.

Istilah analogi perosotan:

- Observable: perosotan yang berisi stream (bola)
- Observer: orang yang mengamati dan siap menerima
- Publisher: orang yang membuat dan mengirim data
- Subscribe: proses observer agar bisa menerima data
- Emit: proses publisher mengirim data ke observer

Marble diagram:

- lingkaran = value yang di-emit
- panah = arah urutan stream
- jarak antar lingkaran = jeda
- garis tegak di ujung panah = stream selesai
- selama tidak ada garis tegak, stream terus berjalan dan harus diakhiri jika tidak dipakai

### Hot dan cold

| | Cold | Hot |
|---|---|---|
| Lokasi data dibuat | di luar stream | di dalam stream |
| Penerima | unicast, satu observer | multicast, banyak observer |
| Waktu kirim | lazy: emit baru mulai setelah subscribe | eager: emit terus walau tidak ada yang subscribe |
| Analogi | CD, harus diputar dulu | radio, tetap menyala dan bisa didengar banyak orang |

Di kelas, Observable adalah contoh cold stream. Subject adalah contoh hot stream.

### Transformasi data

Data diolah dengan operator dari functional programming sebelum sampai ke penerima. Contoh kelas: string `"1"`–`"6"` di-`map` menjadi integer, di-`filter` bilangan ganjil, lalu di-`count`.

- map: mengubah semua elemen. Kelas menyamakannya dengan foreach.
- filter: menyaring sesuai kondisi
- count: menghitung jumlah item

Fungsi di "kotak biru" pada diagram adalah operator.

### Dua library

Keduanya memenuhi reactive stream specification.

- ReactiveX / RxSwift: lebih dulu ada, dikembangkan Netflix, menerapkan Observer Pattern. Menyembunyikan urusan low-level: threading, synchronization, thread-safety, concurrent data structure, non-blocking I/O. Ada untuk banyak bahasa. Situs: http://reactivex.io/
- Combine: framework Apple, deklaratif Swift API untuk nilai yang berubah seiring waktu. Publisher mengekspos nilai, subscriber menerima. Tersedia mulai Xcode 11, sering dipadukan dengan SwiftUI agar UI ikut berubah tanpa diatur manual. Cocok untuk interaksi view dengan presenter atau view model.

## RxSwift 5.5–5.10

### Instalasi

Dependency dari GitHub ReactiveX/RxSwift, lewat Swift Package Manager, CocoaPods, atau Carthage.

CocoaPods, Podfile:

```ruby
use_frameworks!

target 'YOUR_TARGET_NAME' do
  pod 'RxSwift', '~> 5'
  pod 'RxCocoa', '~> 5'
end

target 'YOUR_TESTING_TARGET' do
  pod 'RxBlocking', '~> 5'
  pod 'RxTest', '~> 5'
end
```

Carthage, Cartfile: `github "ReactiveX/RxSwift" ~> 5.0`

SPM: Package Dependencies, URL `https://github.com/ReactiveX/RxSwift`, versi terbaru, centang **RxCocoa** dan **RxSwift**.

### Sifat dasar

RxSwift **tidak memakai multithreading secara default**. Asynchronous belum tentu multi-threading. Kutipan kelas dari GitHub RxSwift: tujuannya memudahkan komposisi operasi asynchronous dan event/data stream.

Contoh tanpa multithreading. Kelas tidak memakai operator `count` karena tidak semua operator ada di RxSwift, jadi item diubah menjadi array dulu baru dihitung.

```swift
Observable.of("1", "2", "3", "4", "5", "6")
  .map { Int($0) ?? 0 }
  .filter { $0 % 2 == 1 }
  .do(onNext: { print("\($0) adalah bilangan ganjil") })
  .toArray()
  .map { $0.count }
  .subscribe(onSuccess: { print("Total bilangan ganjil adalah \($0)") })
```

Output:

```text
1 adalah bilangan ganjil
3 adalah bilangan ganjil
5 adalah bilangan ganjil
Total bilangan ganjil adalah 3
```

Tiga baris pertama keluar satu per satu karena data di-emit satu per satu. Baris keempat adalah hasil akhir.

Keterangan operator:

- `Observable`: tipe objek
- `of`: membuat item menjadi Observable
- `map`, `filter`: transformasi
- `$0`: value yang di-emit
- `do`: melihat atau melakukan aksi di tengah proses, misalnya `print`
- `toArray`: mengubah item yang di-emit menjadi array
- `subscribe`: wajib, untuk berlangganan dan menerima data

Daftar operator lengkap: ReactiveX Operators.

### Tipe Observable

- Observable: emit stream tanpa batas. Untuk proses cepat seperti interaksi UI.
- Single: emit satu data. Untuk data yang tidak berubah dan cukup sekali.
- Maybe: emit satu data atau tidak sama sekali. Contoh update token: jika token belum kedaluwarsa, emit 0 item.
- Completable: hanya selesai atau tidak, tanpa emit data. Contoh menyimpan ke database, yang dibutuhkan hanya berhasil atau tidak.

### Scheduler

Scheduler memisahkan tempat kerja: thread saat ini, dispatch queue, operation queue, thread baru, kumpulan thread, dan run loop. Dua operator: `observeOn` dan `subscribeOn`. Kelas mengatakan `observeOn` lebih sering dipakai daripada `subscribeOn`.

Jika scheduler tidak ditentukan, method dipanggil di thread/scheduler saat ini.

- `subscribeOn`: di mana proses **mengirim** data dilakukan, juga pembuatan urutan (`subscribe`) dan pemanggilan `dispose`.
- `observeOn`: di mana proses **menerima** data dilakukan.

Contoh API karyawan: emit di background, tampil di main.

```swift
getEmployeeNames()
  .observeOn(MainScheduler.instance)
  .subscribeOn(ConcurrentDispatchQueueScheduler(qos: .background))
  .subscribe(onNext: { print($0) })

private func getEmployeeNames() -> Observable<String> {
  let employees = ["Buchori", "Dimas", "Arif", "Gilang", "Widy"]
  return Observable.from(employees)
}
```

Jenis scheduler:

- `CurrentThreadScheduler` (serial): trampolin, default untuk operator yang menghasilkan elemen. Menjadwalkan kerja di thread saat ini.
- `MainScheduler` (serial): kerja UI. Jika `schedule` dipanggil dari main thread, dijalankan segera tanpa penjadwalan. Dioptimalkan untuk `observeOn`. Turunan dari `SerialDispatchQueueScheduler`.
- `SerialDispatchQueueScheduler` (serial): kerja pada `dispatch_queue_t` tertentu, memastikan antrian menjadi serial.
- `ConcurrentDispatchQueueScheduler` (concurrent): beberapa kerja di background. Serial dispatch queue boleh dilewatkan.
- `OperationQueueScheduler` (concurrent): kerja pada `NSOperationQueue`. Cocok untuk bagian-bagian pekerjaan besar di background, dengan `MaxConcurrentOperationCount`.

### Disposable

Setelah subscribe, observer terus menunggu response. Jika data sudah didapat atau halaman ditinggalkan tanpa unsubscribe, request terus berjalan, stream menumpuk, dan terjadi **memory leak**.

Satu subscription disimpan di `Disposable`. Banyak subscription dikumpulkan di `CompositeDisposable`, lalu `dispose()`. Pemanggilan `dispose` manual mengikuti lifecycle iOS, misalnya saat pindah halaman atau aplikasi ditutup. Proses background terhapus segera setelah `dispose`.

`DisposeBag` lebih praktis. Kelas menyebutnya thread safe bag yang menghancurkan disposable pada `deinit`, dan mengembalikan pola ARC (RAII) ke RxSwift. Contoh perubahan:

```swift
let disposeBag = DisposeBag()
disposables.disposed(by: disposeBag)
```

### Subject

Subject dipakai untuk emit data satu per satu dari luar. Observable = cold. Subject = hot. Subject bisa menjadi observable sekaligus observer: bisa subscribe ke observable lain, dan juga bisa emit data baru.

Empat macam, dengan analogi siswa yang terlambat masuk kelas:

- **PublishSubject**: tidak peduli data sebelumnya. Siswa hanya mendengar materi sejak ia masuk. Subscriber kedua tidak menerima 1 dan 2 yang sudah lewat, hanya 3.
- **BehaviorSubject**: peduli nilai terakhir. Butuh nilai awal. Subscriber pertama menerima 0, 1, 2, 3. Subscriber yang masuk setelah `onNext(2)` menerima 2 lalu 3.
- **ReplaySubject**: ingin mengetahui emit sebelumnya sesuai `bufferSize`. `ReplaySubject<Int>.create(bufferSize: 1)` membuat subscriber baru menerima 1 nilai terakhir (2) lalu nilai berikutnya (3).
- **AsyncSubject**: hanya ingin nilai terakhir, dan nilai itu dikirim saat `onCompleted`. Keduanya menerima 3.

Pola umum: `subscribe` dulu, `onNext` untuk emit, `onCompleted` untuk selesai.

### flatMap

`flatMap` mengubah elemen observable menjadi observable sequence, lalu hasil sequence itu bisa digabung dengan sequence lain. Dipakai untuk continuation: proses berikutnya menunggu proses sebelumnya.

Jika hasil `apiCallB` masih dibutuhkan bersama hasil `apiCallA`:

```swift
service.apiCallA()
  .flatMap({ value in
    service.apiCallB(value).flatMap({ next in
      service.apiCallC(value, next)
    })
  })
```

Tanpa flatMap, subscribe di dalam subscribe membuat callback bersarang. Dengan flatMap, tap tombol bisa langsung menyambung ke `API.fetchData` lalu `updateUI`. Subscription tetap `disposed(by:)`.

Komponen Rx yang disebut di bedah studi kasus, bukan di modul dasar:

- RxSwift: inti ReactiveX, tanpa dependency lain
- RxCocoa: ekstensi Cocoa (Shared Sequence, Traits). Bergantung pada RxSwift dan RxRelay
- RxRelay: PublishRelay, BehaviorRelay, ReplayRelay. Bergantung pada RxSwift
- RxTest dan RxBlocking: pengujian. Bergantung pada RxSwift

Studi kasus hanya memakai RxSwift dan RxCocoa.

## Combine 5.11–5.16

### Ketergantungan

Combine diumumkan di WWDC 2019. Menyatukan event dari waktu ke waktu dan bisa menggantikan delegate, notification, timer, completion block, serta callback. Dirancang untuk menghubungkan business logic dengan view SwiftUI. **Tidak perlu dependency**. Sudah ada di Xcode 11 ke atas.

### Tiga komponen

Publisher menghasilkan nilai, Operator bekerja pada nilai itu, Subscriber peduli dan menerima nilai.

- Publisher: sumber yang menghasilkan nilai. Mendeklarasikan **Output** dan **Failure**. Output adalah nilai yang dipancarkan. Failure adalah kesalahan saat emitting. Keduanya sering generic. Contoh: output `String`, failure `URLError`, ditulis `Publisher` dengan pasangan `<Output, Failure>`.
- Operator: menyesuaikan output/failure publisher dengan input/failure subscriber. Bisa mengubah nilai atau tipe, membagi, menduplikasi, atau menggabungkan stream. Operator harus selaras tipe output/failure-nya. Combine punya lebih banyak operator daripada RxSwift.
- Subscriber: meminta dan menerima nilai. Mendeklarasikan **Input** dan **Failure**. Input subscriber harus sama dengan output publisher, dan failure-nya juga harus sama. Tanpa subscriber, komponen lain diam. Kelas menyebut ini "driving the action".

Protocol Publisher yang ditunjukkan kelas:

```swift
protocol Publisher {
  associatedtype Output
  associatedtype Failure: Error

  func subscribe<S: Subscriber>(_ subscriber: S)
    where S.Input == Output, S.Failure == Failure
}
```

Publisher bawaan yang dibahas:

1. **Just**: mengeluarkan satu output lalu selesai. `let justPublisher = Just("Hallo Dicoding")`
2. **Future**: satu nilai lalu selesai atau gagal. Contoh izin kontak. Output `Bool`, failure `Error`. Di completion handler: `completion(.failure(errorType))` atau `completion(.success(grantedAccess))`.
3. **Empty**: tidak pernah menerbitkan nilai, dan secara opsional langsung selesai. `let emptyPublisher = Empty<String, Never>()`
4. **Fail**: langsung berhenti dengan kegagalan. Bisa `Fail<String, Error>(error:)` atau `Fail(outputType: String.self, failure:)`.
5. **Sequence** / `Publisher.Sequence`: urutan elemen. Praktis lewat `.publisher` pada array, string, atau dictionary.

```swift
let stringPublisher = "Hello Dicoding".publisher
let arrayPublisher = [10, 143, 14, 25, 35, 521].publisher
let dictionaryPublisher = [1: "Hello", 2: "Dicoding", 3: "!"].publisher
let sequencePublisher = Publishers.Sequence<[String], Never>(sequence: ["Dicoding", "Indonesia"])
```

6. **Record**: merekam serangkaian input dan completion.

```swift
let recordedPublisher = Record<String, Never> { stream in
  stream.receive("Dicoding")
  stream.receive("Indonesia")
  stream.receive("!")
  stream.receive(completion: .finished)
}
```

Subscriber sebagai operator publisher:

- **assign**: menulis setiap nilai baru ke properti lewat key path. `examplePublisher.assign(to: \.text, on: self.myLabel)`. Saat Xcode 11.7, key path `String?` tidak bisa langsung menjadi `String`. Perlu `map` dulu: `.map { text -> String? in text }.assign(...)`.
- **sink**: subscriber serbaguna. Assign meneruskan data lewat parameter. Sink memakai closure untuk nilai dan closure opsional untuk completion, sehingga aksi lain bisa ditambahkan. Contoh `Just(5)` mencetak nilai lalu completion `finished`.

Contoh operator, setara latihan RxSwift:

```swift
Publishers.Sequence(sequence: ["1", "2", "3", "4", "5", "6"])
  .map { Int($0) ?? 0 }
  .filter { $0 % 2 == 1 }
  .print()
  .count()
  .sink(receiveValue: { print("Total bilangan ganjil adalah \($0)") })
```

Kelas menampilkan log `print()`: `receive subscription`, `request unlimited`, `receive value` untuk 1, 3, dan 5, `receive finished`, lalu total 3. Enam baris awal adalah operator `print`. Baris terakhir adalah hasil subscribe. Keterangan kelas: Publisher mirip Observable, Sequence membuat item menjadi observable item, `map`/`filter`/`count` untuk transformasi, `$0` adalah value, `print` melihat proses, `sink` adalah operator untuk berlangganan.

### Scheduler Combine

Padanan RxSwift: `observeOn` menjadi `receive(on:)`, `subscribeOn` menjadi `subscribe(on:)`.

- `subscribe(on:)`: scheduler untuk operasi subscribe, cancel, dan request. Ini proses **mengirim**.
- `receive(on:)`: scheduler yang **menerima** element dari publisher.

Jika tidak ditentukan, method tetap di thread saat ini.

```swift
getEmployeeNames()
  .subscribe(on: DispatchQueue.global(qos: .background))
  .receive(on: RunLoop.main)
  .sink(receiveValue: { print($0) })

private func getEmployeeNames() -> Publishers.Sequence<[String], Never> {
  let employees = ["Buchori", "Dimas", "Arif", "Gilang", "Widy"]
  return Publishers.Sequence(sequence: employees)
}
```

Jenis scheduler. Selain `ImmediateScheduler`, Combine tidak membuat jenis baru. Ia memperluas API multithreading Swift yang sudah ada.

- `DispatchQueue`: serial, concurrent, main, atau global. Serial dan global untuk background. Main untuk UI.
- `OperationQueue`: `OperationQueue.main` untuk UI, queue lain untuk background.
- `RunLoop`: menjadwalkan kerja dan menerima event. Thread sibuk saat ada kerja, sleep saat tidak ada.
- `ImmediateScheduler`: menjalankan tindakan sinkron segera. Kerja yang tertunda membuat aplikasi berhenti dengan fatal error.

Untuk UI pakai `RunLoop.main`, `DispatchQueue.main`, atau `OperationQueue.main`.

### Cancellable

Padanan Disposable. `.cancel()` membebaskan resource dan menghentikan efek samping seperti timer, network, atau disk I/O.

`AnyCancellable` membuat referensi ke subscriber dan memungkinkan cancel tanpa mengakses subscriber itu sendiri. Paling sering dipakai agar referensi bisa dibersihkan saat deallocation.

Jawaban kelas: antara `assign` dan `sink`, yang lebih sering memakai `AnyCancellable` adalah **sink**. Alasan di modul: subscriber `assign` secara otomatis mengembalikan `AnyCancellable`, sedangkan `sink` tidak, jadi cancellable harus ditetapkan saat memakai sink. Banyak subscription dikumpulkan dengan `.store(in:)` ke `Set<AnyCancellable>`. Tetap unsubscribe saat tidak diperlukan.

```swift
var cancellableSet: Set<AnyCancellable> = []

getEmployeeNames()
  .subscribe(on: DispatchQueue.global(qos: .background))
  .receive(on: RunLoop.main)
  .sink(receiveValue: { print($0) })
  .store(in: &cancellableSet)
```

### Subject Combine

Hanya dua subject bawaan.

- **PassthroughSubject**: semua event setelah subscription. Tidak butuh nilai awal. Nilai yang dikirim sebelum `sink` hilang. Nilai setelah completion juga hilang. Pada contoh kelas, subscribe terjadi setelah `send(1)` dan `send(2)`, jadi output hanya 3 dan 4.
- **CurrentValueSubject**: memberi elemen terbaru lalu semua yang di-emit setelah subscription. Butuh nilai awal. Pada contoh, setelah `send(1)` dan `send(2)` subscriber baru langsung menerima 2, lalu 3 dan 4.

Keduanya memberi pembaruan setiap kali `.send()` dipanggil. Bedanya CurrentValueSubject butuh status awal.

### flatMap Combine

Pola sama dengan RxSwift. `flatMap` mengubah elemen observable menjadi observable sequence dan menggabungkannya. Nested flatMap dipakai jika hasil `apiCallB` masih dibutuhkan oleh `apiCallC`.

## 5.17 Perbedaan RxSwift dan Combine

Backpressure: publisher mengirim data lebih cepat daripada yang bisa ditampung subscriber. Contoh kelas: kurs mata uang berubah tiap 1 detik, tetapi mengambil data butuh lebih dari 1 detik. RxSwift secara historis tidak mendukung backpressure dan tidak memisahkan Flowable dengan Observable seperti RxJava. Combine mendukungnya. Saat membuat custom Subscriber, `receive` harus mengembalikan jumlah item yang ingin diterima. Jika tidak dipedulikan, kembalikan `Demand.unlimited`.

Typed error: RxSwift tidak meminta jenis kesalahan saat membuat publisher. Combine mewajibkan tipe failure. Ada operator penanganan error seperti `mapError` untuk memetakan, mengganti, atau menangani event berikutnya.

Exception handling: Combine punya `tryMap`. Ia mengubah elemen dan berhenti saat closure melempar error, lalu mengirim `failure` yang membungkus error itu. Contoh kelas: angka Arab ke Romawi. Input `[5, 4, 3, 2, 1, 0]` mencetak `V IV III II I` lalu `completion: failure(ParseError())` karena 0 tidak ada di kamus. Kelas menyatakan RxSwift tidak punya fitur try (map, scan, filter) semacam ini.

DisposeBag: memory management pattern RxSwift. Cukup `.disposed(by: disposeBag)`. Dispose normalnya di `deinit`. Combine punya Cancellable yang mirip Disposable, tetapi menurut modul **belum punya CancelBag** yang setara DisposeBag.

Performa: Combine dirancang mengutamakan performa dan menurut pengujian yang dikutip kelas (Stefan Kofler, Anton Nazarov) lebih cepat serta alokasi memorinya lebih kecil. Alasan kelas: RxSwift ditulis di Swift sehingga banyak overhead. Combine closed source dan hanya menampakkan interface Swift, sehingga Apple bisa mengoptimalkan di bawahnya. Pengujian Anton: 0 sampai 10.000.000, `map` kali 2, `filter` kelipatan 2, `flatMap` ke Just, lalu count.

API: keduanya menyelesaikan masalah serupa, termasuk API. Istilah berbeda, tetapi kelas menganggap keduanya framework yang sama dengan cara tulis berbeda. Ada "RxSwift to Apple's Combine Cheat Sheet".

Backward compatibility: Combine minimal iOS 13 / iPadOS / macOS Catalina. RxSwift minimal iOS 8. Kelas juga menyebut pembaruan Apple yang mewajibkan aplikasi App Store mendukung minimal iOS 14, sehingga Combine dan SwiftUI makin masuk akal. Jika masih harus mendukung iOS 12 ke bawah, pakai RxSwift. Jika faktor itu diabaikan, pakai Combine. Mempelajari Combine tetap dianggap investasi.

Tabel persis seperti modul. Tanda centang berarti mendukung atau unggul sesuai kolom kelas.

| Perbandingan | RxSwift | Combine |
|---|---|---|
| Backpressure | tidak | ya |
| Define Type Error | tidak | ya |
| Exception Handling | tidak | ya |
| Disposable Bag | ya | tidak |
| API | ya | ya |
| Performance | tidak (kalah) | ya (lebih baik) |
| Backward Compatibility | ya | tidak |

## 5.18 Latihan RxSwift

Codelab form Register. Masalah starter: `addTarget` + selector `.editingChanged`, flag boolean `isNameValid`, `isEmailValid`, `isPasswordValid`, `isConfirmationPasswordValid`, dan logic UI bercampur. Flag, selector, dan fungsi validasi dihapus.

Library lewat SPM: RxSwift dan RxCocoa. Import keduanya. Satu `DisposeBag`. Alur di `setupRx()`, dipanggil dari `viewDidLoad`.

Validasi:

- nama: `nameTextField.rx.text.orEmpty.skip(1).map { !$0.isEmpty }`
- email: `map { self.isValidEmail(from: $0) }`
- password: `map { $0.count > 5 }`
- konfirmasi password: `Observable.merge` dari confirm field dan password field, masing-masing `elementsEqual` dengan field pasangannya
- tombol: `Observable.combineLatest` keempat stream, hasil `name && email && password && confirmationPassword`. Valid membuat tombol enabled dan `systemGreen`. Tidak valid membuatnya disabled dan `systemGray`.
- error field: `rightViewMode = value ? .never : .always`

Bedah kode:

- `rx.text` mengubah perubahan TextField menjadi stream (RxBinding).
- `.orEmpty` mengubah `String?` menjadi string. Kesalahan diabaikan.
- `.skip(1)` mengabaikan input awal agar error tidak langsung muncul saat aplikasi dibuka.
- `map` memeriksa format. Saat subscribe, true menyembunyikan error dan false menampilkannya.
- `merge` hanya menggabungkan data. `combineLatest` menggabungkan dan mengubahnya menjadi satu output baru. Tombol aktif hanya jika semua valid.
- Stream disimpan di variabel karena stream yang sama juga dipakai `combineLatest`.

## 5.19 Latihan Combine

Form yang sama. Combine bawaan Apple, jadi tidak menambah library. Import `Combine` dan hapus import RxSwift/RxCocoa. Satu `var cancellables: Set<AnyCancellable> = []`. Fungsi `setupCombine()` dipanggil dari `viewDidLoad`.

Perubahan teks tidak memakai `rx.text`. Pakai `NotificationCenter.default.publisher(for: UITextField.textDidChangeNotification, object: textField)`, lalu `.map` mengambil teks, `.replaceNil(with: "")` sebagai padanan `.orEmpty`, lalu `.map` validasi. Hasilnya `.sink` dan `.store(in: &cancellables)`.

Konfirmasi password memakai `Publishers.Merge` dari publisher password dan confirm password. Tombol memakai `Publishers.CombineLatest4` lalu `.map` AND keempat boolean. Aturan validasi sama dengan latihan RxSwift. Jika semua valid, tombol Sign Up aktif.

Catatan modul: di bagian "Tahapan Proses" tertulis "menggunakan RxSwift", tetapi implementasi seluruhnya Combine. Jangan tertukar.

## 5.20 Studi kasus RxSwift: The Meals App

Tujuan: mengganti callback dengan RxSwift agar `MealRepository` mudah dibaca. Starter: project The Meals yang sudah punya locale database. RxSwift dipasang lewat SPM. Centang RxCocoa dan RxSwift. UI tidak berubah. Yang berubah adalah kode.

Lima titik yang dibungkus Observable:

1. data dari remote/API
2. status berhasil atau tidak saat menambah data ke database
3. data dari database
4. pemanggilan dari MealRepository ke HomeInteractor
5. pengiriman dari HomeInteractor ke HomePresenter

Perubahan tipe:

- `RemoteDataSource.getCategories() -> Observable<[CategoryResponse]>`, dibuat dengan `Observable.create`
- `LocaleDataSource.getCategories() -> Observable<[CategoryEntity]>`
- `LocaleDataSource.addCategories(from:) -> Observable<Bool>`
- `MealRepository.getCategories() -> Observable<[CategoryModel]>`
- `HomeUseCase` dan `HomeInteractor.getCategories() -> Observable<[CategoryModel]>`, isinya `repository.getCategories()`

Alur repository:

```swift
func getCategories() -> Observable<[CategoryModel]> {
  return self.locale.getCategories()
    .map { CategoryMapper.mapCategoryEntitiesToDomains(input: $0) }
    .filter { !$0.isEmpty }
    .ifEmpty(switchTo: self.remote.getCategories()
      .map { CategoryMapper.mapCategoryResponsesToEntities(input: $0) }
      .flatMap { self.locale.addCategories(from: $0) }
      .filter { $0 }
      .flatMap { _ in self.locale.getCategories()
        .map { CategoryMapper.mapCategoryEntitiesToDomains(input: $0) }
      }
    )
}
```

Arti flow menurut kelas:

1. Cek database. Hasilnya list `CategoryEntity` di dalam Observable.
2. Jika tidak ada data, request API. Jika ada, langsung ke interactor. Pengecekan memakai `.filter`.
3. Response API adalah list `CategoryResponse` di dalam Observable.
4. Response di-map menjadi `CategoryEntity`, disimpan ke Realm. Statusnya juga Observable.
5. Jika status true, data `CategoryEntity` dibaca lagi.
6. Di-map menjadi `CategoryModel` dan diteruskan ke interactor.

HomePresenter:

```swift
class HomePresenter: ObservableObject {
  private let disposeBag = DisposeBag()

  func getCategories() {
    loadingState = true
    homeUseCase.getCategories()
      .observe(on: MainScheduler.instance)
      .subscribe { result in
        self.categories = result
      } onError: { error in
        self.errorMessage = error.localizedDescription
      } onCompleted: {
        self.loadingState = false
      }.disposed(by: disposeBag)
  }
}
```

Perhatikan ejaan operator di cuplikan presenter kelas: `.observe(on:)`, bukan `.observeOn` yang dipakai di modul scheduler.

## 5.21 Studi kasus Combine: The Meals App

Bukan lanjutan project RxSwift. Mulai dari starter yang menambahkan Realm. Combine tidak perlu dimasukkan sebagai library. Titik perubahannya sama dengan 5.20. Tampilan tidak berubah.

Tipe menjadi `AnyPublisher` dengan failure `Error`:

- remote: `AnyPublisher<[CategoryResponse], Error>`
- locale get: `AnyPublisher<[CategoryEntity], Error>`
- locale add: `AnyPublisher<Bool, Error>`
- repository, use case, dan interactor: `AnyPublisher<[CategoryModel], Error>`

API dan database dibungkus `Future`, lalu `.eraseToAnyPublisher()`. `Future` mengambil nilai dan error. Di akhir, `Future` diubah menjadi `AnyPublisher`.

Alur repository memakai `flatMap` dan mengecek `isEmpty`, bukan `ifEmpty(switchTo:)`:

```swift
func getCategories() -> AnyPublisher<[CategoryModel], Error> {
  return self.locale.getCategories()
    .flatMap { result -> AnyPublisher<[CategoryModel], Error> in
      if result.isEmpty {
        return self.remote.getCategories()
          .map { CategoryMapper.mapCategoryResponsesToEntities(input: $0) }
          .flatMap { self.locale.addCategories(from: $0) }
          .filter { $0 }
          .flatMap { _ in self.locale.getCategories()
            .map { CategoryMapper.mapCategoryEntitiesToDomains(input: $0) }
          }
          .eraseToAnyPublisher()
      } else {
        return self.locale.getCategories()
          .map { CategoryMapper.mapCategoryEntitiesToDomains(input: $0) }
          .eraseToAnyPublisher()
      }
    }.eraseToAnyPublisher()
}
```

`.eraseToAnyPublisher()` wajib di akhir karena hasil `map` belum tentu bertipe `AnyPublisher`. Memanggilnya pada state yang belum selesai dianggap ambigu. Pastikan rantai operator selesai dulu.

HomePresenter:

```swift
import Combine

class HomePresenter: ObservableObject {
  private var cancellables: Set<AnyCancellable> = []

  func getCategories() {
    loadingState = true
    homeUseCase.getCategories()
      .receive(on: RunLoop.main)
      .sink(receiveCompletion: { completion in
        switch completion {
        case .failure:
          self.errorMessage = String(describing: completion)
        case .finished:
          self.loadingState = false
        }
      }, receiveValue: { categories in
        self.categories = categories
      })
      .store(in: &cancellables)
  }
}
```

Kelas juga menunjukkan bahwa presenter SwiftUI sudah memakai Combine lewat `ObservableObject` dan `@Published` (`categories`, `errorMessage`, `loadingState`). `ObservableObject` adalah objek dengan publisher yang memancarkan sinyal sebelum objek berubah.

## 5.22 Rangkuman, untuk jawaban kuis

- Reactive Programming: sistem memantau variabel dan menyesuaikan perilaku saat variabel berubah. Juga: fokus pada asynchronous data stream.
- Asynchronous: dua proses atau lebih berjalan bersamaan tanpa saling menunggu. Synchronous: satu proses sampai selesai, baru proses berikutnya.
- Data stream: menangani data yang masuk secara bersamaan, memakai aliran data sebagai model.
- Manfaat tiga butir: real-time UX kompleks, asynchronous tanpa callback di mana-mana, mengolah data dengan mudah.
- Analogi perosotan dan marble diagram seperti bagian 5.2.
- Hot vs cold seperti tabel di bagian 5.2.
- Transformasi memakai operator: `map` mengubah elemen seperti foreach, `filter` menyaring, `count` menghitung.
- ReactiveX dari Netflix, menerapkan Observer Pattern, menyembunyikan threading sampai non-blocking I/O. RxSwift adalah ReactiveX untuk Swift.
- Combine adalah framework bawaan Xcode sejak Xcode 11, biasanya dengan SwiftUI.
- Tabel perbedaan RxSwift dan Combine sama dengan tabel 5.17.

## Padanan istilah yang sering ditanya

| RxSwift | Combine |
|---|---|
| Observable | Publisher |
| subscribe | sink atau assign |
| Disposable / DisposeBag | Cancellable / Set AnyCancellable dan store(in:) |
| observeOn | receive(on:) |
| subscribeOn | subscribe(on:) |
| MainScheduler.instance | RunLoop.main, DispatchQueue.main, atau OperationQueue.main |
| PublishSubject | PassthroughSubject |
| BehaviorSubject | CurrentValueSubject |
| rx.text.orEmpty | NotificationCenter textDidChangeNotification lalu replaceNil(with: "") |
| Observable.merge | Publishers.Merge |
| Observable.combineLatest | Publishers.CombineLatest4 untuk empat stream |
| ifEmpty(switchTo:) pada repository Meals | flatMap yang mengecek result.isEmpty |
| tidak ada tipe failure pada publisher | Output dan Failure wajib |

## Jangan tertukar saat menjawab

- GitHub bukan dependency manager. Linter bukan nama library. Subject bukan bagian Builder. MVC bukan salah satu dari tiga kelompok design pattern.
- Studi kasus Clean Architecture memakai Alamofire dan Realm, bukan RxSwift dan Combine.
- RxSwift tidak multithreaded secara default. Scheduler ditambahkan eksplisit.
- `subscribeOn` mengirim, `observeOn` menerima. Di Combine, `subscribe(on:)` mengirim, `receive(on:)` menerima.
- Observable cold, Subject hot.
- Combine tidak butuh dependency dan baru sejak Xcode 11. RxSwift butuh package dan bisa dari iOS 8.
- Menurut modul, Combine unggul di backpressure, typed error, exception handling, dan performa. RxSwift unggul di DisposeBag dan backward compatibility. API keduanya ada.
- Latihan form RxSwift memakai `rx.text`. Latihan form Combine memakai NotificationCenter, bukan `rx.text`.
- Studi kasus Meals RxSwift memakai `filter` dan `ifEmpty(switchTo:)`. Versi Combine memakai `flatMap`, cek `isEmpty`, dan `eraseToAnyPublisher`.
- Presenter RxSwift memakai `observe(on: MainScheduler.instance)` dan `DisposeBag`. Presenter Combine memakai `receive(on: RunLoop.main)` dan `store(in:)`.
- Dependency Injection dan Dependency Inversion bukan hal yang sama. DI melepas tight coupling. Dependency Inversion memakai abstraction supaya high-level tidak bergantung pada low-level.
- Service Locator aktif: class sendiri yang mengambil dependency. DI pasif: pemanggil atau application yang menyuntikkan dependency.
- Tiga cara manual menurut kelas: Constructor/Initializer Injection, Methode Injection, dan Property Injection. Ejaan di modul adalah Methode, bukan Method.
- Di modul 6.2 constructor memakai `init(engine:)`. Di rangkuman 6.13 contoh DI memakai `init(by:)` dan `Car(by:)`. Keduanya muncul di kelas.
- Library DI kelas: Swinject dan Cleanse. Bukan Dagger sebagai jawaban iOS. Dagger dan Guice hanya inspirasi Cleanse. Dagger 2 ditulis Google, Dagger versi 1 ditulis Square.
- Studi kasus DI di The Meals App memakai manual injection berupa Singleton, lewat kelas `Injection`, bukan Swinject dan bukan Cleanse.
- Angka pembanding Swinject dan Cleanse di kelas diukur 27 Desember 2022: popularitas 9.5 lawan 8.0, bintang sekitar 5.571 lawan 1.712. Keduanya Code Quality L3 menurut Lumnify. Dari 9 perbandingan, Cleanse menang 5. Swinject hanya menang Last Push dan Starts.

## ID tutorial Dependency Injection

| Modul | ID |
|---|---|
| 6.1 Pengantar Dependency Injection | 11532 |
| 6.2 Manual Dependency Injection | 11537 |
| 6.3 Service Locator | 11542 |
| 6.4 Perbedaan Dependency Injection dengan Dependency Inversion | 11552 |
| 6.5 Swinject | 11557 |
| 6.6 Swinject: Konsep Dasar | 11562 |
| 6.7 Swinject: Fitur-Fitur yang Dimiliki | 11567 |
| 6.8 Cleanse | 11572 |
| 6.9 Cleanse: Konsep Dasar | 11577 |
| 6.10 Cleanse: Contoh Penerapan | 11580 |
| 6.11 Perbedaan Swinject, Cleanse, dan Manual Injection | 11582 |
| 6.12 Studi Kasus: Menganalisis Penggunaan Dependency Injection | 11547 |
| 6.13 Rangkuman Dependency Injection | 29700 |
| 6.14 Kuis Dependency Injection | 29750 |

## Dependency Injection 6.1–6.4

### Definisi yang dipakai kelas

Dependency adalah object yang dibutuhkan untuk melakukan suatu proses. Contoh kelas: class `Car` membutuhkan class `Engine` untuk berjalan, jadi `Engine` adalah dependency dari `Car`.

Dependency Injection adalah design pattern yang paling populer di OOP. Kelas menyamakannya dengan pola yang membuat aplikasi lebih mudah dipelihara dan dikembangkan, dan ikut menaikkan modularization. Modul pengantar mengaitkannya dengan Don't Repeat Yourself, ditulis kelas sebagai **Dry**, dan dengan SOLID.

Rangkuman 6.13 merumuskan DI sebagai teknik mengurangi ketergantungan antarkomponen. Mekanismenya memasukkan setiap ketergantungan secara eksplisit ke komponen asalnya, supaya dependency bisa dikelola dan diganti.

Tanpa DI, `Engine` dibuat di dalam `Car`:

```swift
class Engine {
  func start() {
    print("start Engine")
  }
}

class Car {
  private let engine = Engine()
  func start() {
    engine.start()
  }
}
```

Akibatnya:

- `Car` dan `Engine` tightly coupled. Engine lain berarti class `Car` baru.
- Unit testing lebih sulit. Yang dipakai harus real object `Engine`. Test-double, fake object, dan mock object tidak bisa dipakai.
- Analogi kelas: mobil bensin yang terikat pada mesinnya harus dibuat ulang jika ingin menjadi mobil listrik. Jika mesin bisa dibongkar pasang, cukup ganti mesin.

DI mengeluarkan `Engine` lalu memasukkannya (inject) ke `Car`. Kelas menyebut ini inversion of control. Manfaat yang disebut: ease of refactoring dan reusability, misalnya `Engine` yang sama dipakai `CarB` dan `CarC`, atau diganti `Electric Engine`.

### Tiga cara manual

Kelas memakai ejaan **Methode Injection**.

Constructor/Initializer Injection memindahkan `Engine` ke initializer. `engine` bertipe non-optional dan `private let`.

```swift
class Car {
  private let engine: Engine
  init(engine: Engine) {
    self.engine = engine
  }
  func start() {
    engine.start()
  }
}

let engine = Engine()
let car = Car(engine: engine)
car.start()
```

Methode Injection untuk kelas yang tidak bisa ditambahi constructor karena sudah dibuat sistem. Dependency dikirim lewat setter setelah objek dibuat. `engine` optional.

```swift
class Car {
  private var engine: Engine? = nil
  func start() {
    engine?.start()
  }
  func setEngine(_ engine: Engine) {
    self.engine = engine
  }
}

let car = Car()
car.setEngine(Engine())
car.start()
```

Property Injection mengubah variabel di dalam objek. Di contoh kelas, `engine` adalah `var` yang bisa diisi dari luar, bukan lewat setter.

```swift
class Car {
  var engine: Engine? = nil
  func start() {
    engine?.start()
  }
}

let car = Car()
car.engine = Engine()
car.start()
```

Hasil yang ditekankan kelas: `Car` bisa berbeda hanya dengan mengganti `Engine` yang dimasukkan, testing lebih mudah, dan kode menjadi loosely coupled. Loosely coupled di kelas berarti mengurangi dependensi supaya class tidak saling terikat.

### Service Locator

Alternatif yang juga mengurangi couple. Buat class yang menyimpan dependency, lalu panggil dari tempat yang membutuhkan.

```swift
class ServiceLocator: NSObject {
  func getEngine() -> Engine {
    return Engine()
  }
}

class Car {
  private let engine = ServiceLocator.init().getEngine()
  func start() {
    engine.start()
  }
}
```

Perbedaan kontrol:

- Service Locator: `Car` yang mengontrol object mana yang diambil. Analogi kelas: pasien mengambil obat sendiri, aktif.
- Dependency Injection: `Application` yang mengontrol dan memberikan object. Analogi kelas: dokter yang menyuntikkan obat, pasien pasif.

Rangkuman mengulang analogi yang sama dan menambahkan contoh DI dengan label parameter `by`, bukan `engine`:

```swift
class Car {
  private let engine: Engine
  init(by engine: Engine) {
    self.engine = engine
  }
  func start() {
    engine.start()
  }
}

let engine = Engine()
let car = Car(by: engine)
car.start()
```

Di modul 6.2 parameter constructor bernama `engine`. Di rangkuman 6.13 parameter itu bernama `by`. Ikuti teks soal: jika soalnya dari rangkuman, jawabannya `Car(by:)`.

### Dependency Injection dan Dependency Inversion

Keduanya tidak sama.

- Dependency Inversion: high-level module tidak boleh bergantung pada low-level module. Caranya membuat abstraction yang membalik arah dependency. Contoh kelas: interface repository di Clean Architecture. Mengubah repository tidak perlu mengubah class yang sudah ada, karena Open Closed Principle.
- Dependency Injection: menghindari komponen tightly coupled, supaya aplikasi scalable dan lebih mudah diubah mengikuti kebutuhan bisnis.

Menggabungkan keduanya menaikkan separation of concern dan reusability.

Rumusan rangkuman untuk inversion: sebuah modul tidak boleh mengandalkan implementasi spesifik modul lain, tetapi harus mengandalkan interface yang didefinisikan modul lain. Tekanannya pada interface, bukan pada injeksi objek.

### Masalah manual injection dan service locator

Keduanya mengharuskan parameter `Engine` diisi setiap kali `Car` dibuat. Aplikasi yang membesar menghasilkan boilerplate, peluang bug naik, dan instance yang tidak terpakai harus dihapus manual. Salah urus memori bisa memory leak.

Solusi kelas: library yang menginjeksi otomatis. Dua nama yang dibahas: **Swinject** dan **Cleanse**.

## Swinject 6.5–6.7

Swinject adalah framework DI yang ringan untuk Swift. Ia memecah aplikasi menjadi komponen loosely-coupled supaya lebih mudah dikembangkan, diuji, dan dipelihara. Kelas mengatakan Swinject ditopang generic type system dan first class function, supaya dependency didefinisikan secara sederhana dan lancar.

Instalasi sama seperti linter: CocoaPods, Carthage, atau Swift Package Manager. Repositori yang disebut modul: GitHub Swinject.

### Register dan resolve

Service dan komponen didaftarkan ke `Container`. Komponen dibuat oleh closure `register`, dan closure itu disebut factory. `resolve` mengambil instance.

```swift
let container = Container()
container.register(Engine.self) { _ in Engine() }
container.register(Car.self) { resolver in
  Car(engine: resolver.resolve(Engine.self)!)
}

let car = container.resolve(Car.self)
car?.start()
```

Setelah `Car` dan `Engine` terdaftar, pemanggil tidak lagi merakit hubungan `Car` ke `Engine` di tempat pemakaian. Resolver yang tidak dipakai ditulis `_`.

### Storyboard dan SceneDelegate

Contoh pertama menaruh container di `SceneDelegate`, membuat `UIWindow` manual, lalu `rootViewController` diambil dari `container.resolve(ViewController.self)`. `ViewController` punya `var car: Car?` yang diisi saat register, dan `viewDidLoad` memanggil `car?.start()`.

Kelas lalu memindahkan registrasi supaya SceneDelegate kembali ke bentuk bawaan. Library tambahannya **SwinjectStoryboard**. Ada issue di Swinject 2.7.x, jadi kelas menyuruh downgrade ke **2.6.x**. SPM pada contoh ini bisa error. Saran kelas: Carthage, ditulis juga **Cartage**, atau CocoaPods. Catatan modul: saat itu memakai iOS 14. Target contoh: `WeatherAppWithSwinject`.

```ruby
platform :ios, '14.0'

target 'WeatherAppWithSwinject' do
  use_frameworks!
  pod 'Swinject', '2.6.0'
  pod 'SwinjectStoryboard'
end
```

Berkas `SwinjectStoryboard+Extension.swift` memakai `defaultContainer` dan `storyboardInitCompleted`. Hasil menjalankan aplikasi di kelas: teks `start Engine`.

```swift
extension SwinjectStoryboard {
  @objc class func setup() {
    defaultContainer.register(Engine.self) { _ in Engine() }
    defaultContainer.register(Car.self) { resolver in
      Car(engine: resolver.resolve(Engine.self)!)
    }
    defaultContainer.storyboardInitCompleted(ViewController.self) { resolver, controller in
      controller.car = resolver.resolve(Car.self)
    }
  }
}
```

### Fitur yang disebut modul

- Pure Swift Type Support: lagi-lagi generic type system dan first class function.
- Injection with Argument: argumen ditulis setelah parameter resolver pada closure register. Contoh kelas memakai nama `Toyoto` dan `Teslu`, bukan ejaan merek aslinya. `convenience init(name:)` mengisi `hasEngine` dengan `false`. Di materi, assignment properti tertulis `hasEnigne`. Satu argumen `"Toyoto"` menghasilkan `hasEngine == false`. Dua argumen `"Teslu"` dan `true` menghasilkan `hasEngine == true`.

```swift
container.register(Car.self) { _, name in
  Car(name: name)
}
container.register(Car.self) { _, name, hasEngine in
  Car(name: name, hasEngine: hasEngine)
}

let toyoto = container.resolve(Car.self, argument: "Toyoto")!
let teslu = container.resolve(Car.self, argument: "Teslu", true)
```

- Initializer, property, dan method injection juga bisa dilakukan di dalam closure register. Contoh initializer di modul memanggil `Car(pet: resolver.resolve(Engine.self)!)`. Contoh property membuat `toyoto` lalu mengisi `toyoto.engine`. Contoh method membuat `teslu` lalu memanggil `teslu.setEngine(...)`.
- Container Hierarchy adalah pohon container untuk membagi register. `Container(parent:)` membuat child. Service yang terdaftar di parent bisa di-resolve dari child. Service yang terdaftar di child tidak ketemu di parent. Di contoh, `Car` adalah protocol dan `Toyoto` adalah class.

```swift
let parentContainer = Container()
parentContainer.register(Car.self) { _ in Toyoto() }
let childContainer = Container(parent: parentContainer)
let toyoto = childContainer.resolve(Car.self)
print(toyoto != nil) // true
```

Arah sebaliknya, resolve `Car` dari parent setelah register hanya ada di child, hasilnya `nil`.

Rangkuman memakai rumusan lain untuk container hierarchy: struktur yang menyimpan objek untuk diinjeksikan ke kelas lain. Container bisa berisi objek yang diberikan langsung ke Swinject, atau objek dari container lain dalam hierarki.

Fitur lain yang hanya disebut namanya:

- Initialization Callback
- Circular Dependency Injection
- Object scope: None (Transient), Graph, Container (Singleton), dan Hierarchy
- Reference type dan value type
- Self-registration atau self-binding
- Thread Safety
- Modular Component

## Cleanse 6.8–6.10

Cleanse adalah framework DI Swift buatan **Square**, dirancang dengan mempertimbangkan pengalaman developer. Inspirasinya **Dagger** dan **Guice**. Kelas mengingat Square lewat Retrofit dan OkHttp. Instalasi: CocoaPods, Carthage, atau Swift Package Manager.

Dagger 2 ditulis Google dan banyak dipakai. Dagger versi 1 ditulis Square. Karena itu kelas menyebut Cleanse kuat. Dagger bukan tool yang sederhana, Cleanse juga tidak.

Rangkuman menambahkan manfaat yang tidak diuraikan di modul konsep: Cleanse memudahkan pemeliharaan dan pengujian, termasuk mendaftarkan mock object sebagai dependency saat pengujian.

### Bagian Cleanse

- Component dan subcomponent: perekat yang menginjeksi objek saat dibutuhkan. Menentukan module yang dipakai dan kelas tempat Cleanse dipakai. Graph dimulai di `RootComponent`, dan di situlah graph hidup. Kelas menulis ejaan `Ceanse` sekali. Component Cleanse setara component Dagger.
- Module: blok pembangun component. Di sini diatur cara dependency dibuat. Setara module Dagger.
- Scope: siklus dependency. Cleanse punya dua scope, **singleton** dan **unscoped**. Singleton memakai instance yang sama. Unscoped membuat instance baru setiap kali. Kelas juga menulis `dependecie` dan `unscrope`.
- Type tag: parameter bernama untuk membedakan objek bertipe sama, misalnya `String` untuk URL dan `String` untuk token. Setara named provider di Dagger.
- Property Injection: mengisi dependency setelah inisialisasi. Dipakai saat sistem yang membuat objek, misalnya AppDelegate dan SceneDelegate.
- Assisted Injection: objek tambahan yang bukan bagian dari graph ikut membuat instance. Contoh kelas: pengguna memilih item, lalu detail view controller menampilkan item itu.
- Multibinding: objek yang diberikan dimasukkan ke array. Dokumentasi yang dikutip kelas mengatakan dictionary dan set mungkin, tetapi keduanya belum didukung.

### Mesin kopi

Contoh penerapan merakit heater dan pump.

`Pump` punya `pump()`. `Heater` punya `on()`, `off()`, dan `isHot`. `Thermosiphon` adalah `Pump` yang hanya memompa jika `heater.isHot`, lalu mencetak `=> => Memompa Air => =>`. `ElectricHeater` menyimpan `heating`. `on()` mencetak `~ ~ ~ Memanaskan Air ~ ~ ~` dan membuat `heating` true.

`CoffeeMaker` awalnya menyimpan `Heater` dan `Pump` langsung. `brew()` menyalakan heater, memompa, mencetak bahwa kopi siap, lalu mematikan heater. String di modul memakai emoji cangkir.

Perakitan manual:

```swift
let electricHeater = ElectricHeater()
let thermosiphon = Thermosiphon(heater: electricHeater)
let coffeeMaker = CoffeeMaker(heater: electricHeater, pump: thermosiphon)
coffeeMaker.brew()
```

Alur dependency: `CoffeeMaker` butuh `Thermosiphon` dan `ElectricHeater`. `Thermosiphon` juga butuh `ElectricHeater`.

`PumpModule` memakai `UnscopedBinder` dan mengikat `Pump` ke `Thermosiphon.init`.

```swift
struct PumpModule: Module {
  static func configure(binder: UnscopedBinder) {
    binder
      .bind(Pump.self)
      .to(factory: Thermosiphon.init)
  }
}
```

`DripCoffeeModule` memakai `Binder<Singleton>`, mengikutkan `PumpModule`, lalu mengikat `Heater` ke `ElectricHeater.init` dengan `sharedInScope()`. Heater singleton karena pembuatannya dianggap mahal, supaya tidak ada instance baru setiap pemanggilan. Prosa kelas sekali menulis `DripCoffeModule`. Nama tipe di kode adalah `DripCoffeeModule`.

`CoffeeMaker` kemudian diubah: `heater` menjadi `Provider<Heater>`, `pump` tetap `Pump`. `brew()` memanggil `heater.get().on()` dan `heater.get().off()`. Provider meminta lazy evaluation, sehingga heater yang mahal memakai instance yang sama saat mesin kopi dibangun kedua kali.

`CoffeeMakerComponent` adalah `RootComponent`. `Root` adalah `CoffeeMaker`. `configureRoot` mengikat factory ke `CoffeeMaker.init`. `configure` hanya `include` `DripCoffeeModule`, karena pump sudah ada di dalamnya. Root objeknya `CoffeeMaker`. Dependency module-nya `DripCoffeeModule`.

Pemanggilan:

```swift
let coffeeMaker = try? ComponentFactory.of(CoffeeMakerComponent.self).build(())
coffeeMaker?.brew()
```

Pengujian di kelas membuat `coffeeMaker` dan `anotherCoffeeMaker`, memasang breakpoint di kedua `brew()`, lalu menekan Step Over. Kelas menyebut Step Over ikon keempat pada tool debugging. Alamat memori `Heater` yang dicatat modul sama, yaitu `0x0000000109d9e970`, karena dibungkus `Provider`. Gambar terakhir: di dalam `CoffeeMakerComponent` ada satu module `DripCoffee`, dan module itu membawa `PumpModule`.

## Perbandingan library dan manual 6.11

Angka kelas, diambil 27 Desember 2022:

| | Swinject | Cleanse |
|---|---|---|
| Popularitas | 9.5 | 8.0 |
| Bintang | sekitar 5.571 | 1.712 |
| Code Quality | L3 | L3 |

Code Quality dihitung Lumnify, tingkat L1 sampai L5. Halaman pembanding yang disebut: Swinject vs Cleanse.

Catatan versi, dihitung saat Desember 2022: Swinject belum terdengar rilis baru sejak 3 tahun, meskipun popularitasnya 9.5. Cleanse rilis terakhir 2 tahun sebelumnya. Kelas tetap menganggap Square sebagai jaminan karena Retrofit, Okhttp, Dagger 2.0, Leakcanary, dan akun GitHub `https://github.com/square/` yang aktif.

Sumber perbandingan lain: Cleanse vs typhoon vs Swinject vs dyci-main vs Guise vs Kraken vs Alchemic vs Resolver vs pilgrim. Dari 9 perbandingan, 5 dimenangkan Cleanse. Swinject hanya menang di Last Push dan Starts.

Wawancara kelas: mayoritas developer iOS yang ditanya, di Indonesia dan di luar negeri, mengatakan manual injection sudah cukup. Nama yang disebut: **Mani Ramezan**, Software Development Engineer di **comiXology**, anak perusahaan Amazon. Jawabannya di Discord: ia selalu menangani DI secara manual, tidak banyak tahu tentang library seperti Swinject. Aplikasi iOS tidak punya infrastruktur DI seperti Java dan C#, jadi belum ada pengaturan yang semudah platform lain. Untuk skala aplikasi yang ia kerjakan, manual sudah cukup, dan pada kasus terburuk ia membuat implementasi sendiri.

Empat hal yang harus dipikirkan sebelum memakai library pihak ketiga:

- Jenis proyek: belajar boleh eksplorasi luas. Bisnis harus menimbang prioritas dan dampaknya.
- Scale: library yang menambah bug saat scaling membuang cost.
- Developer: jumlah orang dan kemampuan tim.
- Anggaran: biaya MVP dan kelanjutannya. Jangan sampai satu library membuat anggaran membengkak.

Referensi yang dicantumkan modul: Dependency Injection in Swift oleh Learn App Making, Dependency Injection in Swift oleh Cocoacasts, Dependency Injection in Practice oleh Race Condition, dokumentasi Swinject, tulisan Ali Akhtar tentang Swinject, dokumentasi Cleanse, serta dua tulisan Marsel Tzatzo tentang Cleanse di Better Programming. Rangkuman juga menunjuk halaman Swift Dependency Injection untuk alternatif selain Swinject dan Cleanse.

## Studi kasus The Meals App 6.12

Kelas mengatakan DI sudah dipakai di The Meals App. Proyek yang dibuka adalah hasil latihan mengganti callback dengan Combine. Yang dipakai adalah manual dependency berbentuk **Singleton**: satu instance dan satu cara akses. Berguna untuk objek yang dipakai banyak class terus-menerus, seperti networking dan database. Penjelasan Singleton yang dirujuk ada di modul Clean Architecture.

`RemoteDataSource` tidak bergantung pada kelas lain. Initializer private. Aksesnya `RemoteDataSource.sharedInstance`.

`LocaleDataSource` bergantung pada `Realm`. `sharedInstance` adalah closure `(Realm?) -> LocaleDataSource`. Pemanggil membuat `Realm` dulu, lalu memasukkan realm itu ke closure.

`MealRepository` butuh keduanya. Initializer private. `sharedInstance` bertipe `MealInstance`, yaitu `(LocaleDataSource, RemoteDataSource) -> MealRepository`. Properti `remote` dan `locale` fileprivate.

Kelas `Injection` yang merakit semuanya:

```swift
final class Injection: NSObject {
  private func provideRepository() -> MealRepositoryProtocol {
    let realm = try? Realm()
    let locale = LocaleDataSource.sharedInstance(realm)
    let remote = RemoteDataSource.sharedInstance
    return MealRepository.sharedInstance(locale, remote)
  }

  func provideHome() -> HomeUseCase {
    let repository = provideRepository()
    return HomeInteractor(repository: repository)
  }

  func provideDetail(category: CategoryModel) -> DetailUseCase {
    let repository = provideRepository()
    return DetailInteractor(repository: repository, category: category)
  }
}
```

Presenter tidak membuat repository dan data source sendiri.

```swift
let homeUseCase = Injection.init().provideHome()
let homePresenter = HomePresenter(homeUseCase: homeUseCase)

let detailUseCase = Injection.init().provideDetail(category: category)
let presenter = DetailPresenter(detailUseCase: detailUseCase)
```

View Home dan Detail tidak memikirkan layer data. Kelas mengizinkan versi Swinject atau Cleanse, dan menyebut pull request jika berhasil dijalankan.

## Rangkuman yang paling sering jadi bahan kuis

- DI memasukkan dependency secara eksplisit supaya komponen tidak tightly coupled dan lebih mudah diuji serta diganti.
- Loosely coupled mengurangi dependensi supaya class tidak saling terikat.
- Tiga cara manual: Constructor/Initializer Injection, Methode Injection, Property Injection.
- Service Locator menyediakan service yang menjadi dependency. Pasien aktif mengambil obat sendiri. DI pasif, obat disuntikkan dokter.
- Di kode, Service Locator membuat `Car` mengambil `Engine`. DI membuat application atau pemanggil yang menyediakan `Engine`.
- Dependency inversion mengandalkan interface. Dependency injection menginjeksi dependency. Jangan ditukar.
- Dua library otomatis yang dibahas: Swinject dan Cleanse.
- Fitur Swinject yang diringkas: Pure Swift Type Support, Injection with Argument, Initializer/Property/Method Injections, dan Container Hierarchy.
- Cleanse buatan Square, terinspirasi Dagger dan Guice, dan di rangkuman disebut bisa mendaftarkan mock object untuk pengujian.
- Sebelum memakai library, timbang jenis proyek, scale, developer, dan anggaran MVP.

## Jawaban kuis Dependency Injection yang sudah dikerjakan

Simpan jawaban ini persis seperti opsi di kelas.

1. Library pihak ketiga untuk injection otomatis, **kecuali Method Injection**. Cleanse, Resolver, dan Swinject adalah library. Method Injection adalah cara manual.
2. Saat berada dalam tim dan ingin memakai library DI, yang mempermudah implementasi: **meratakan pengetahuan antar anggota tim terkait library DI sebelum diimplementasikan**. Anggaran, prioritas dampak, dan strategi scaling adalah pertimbangan lain.
3. Library DI buatan Square yang terinspirasi Dagger dan Guice: **Cleanse**. Bukan Swinject, Resolver, atau Needle.
4. Fitur Swinject, **kecuali Tightly Coupled**. Yang termasuk fitur: Container Hierarchy, Injection with Argument, dan Pure Swift Type Support.
5. Yang bukan manfaat DI: **kode menjadi tightly coupled (saling terikat erat)**. Manfaatnya: mudah diuji dengan test-double (mock/stub), mudah di-refactor, dan reusability naik.
