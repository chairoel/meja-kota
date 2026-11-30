# Test-Driven Development

Catatan belajar dari modul 8 kelas Menjadi iOS Developer Expert. Isinya disusun ulang supaya bisa dipelajari tanpa membuka setiap artikel. Kuis modul (8.10) tidak dicatat.

Modul ini 235 menit: 9 artikel lalu 1 kuis. Yang dibahas di sini artikel 8.1 sampai rangkuman 8.9.

| Kode | Artikel | Inti |
| --- | --- | --- |
| 8.1 | Pengantar TDD | Tes ditulis lebih dulu, kode produksi menyusul |
| 8.2 | Workflow TDD | Red, green, refactor |
| 8.3 | Aplikasi segitiga | Spesifikasi lewat use case, sebelum ada kode |
| 8.4 | Validasi masukan | Tes gagal dulu, baru fungsi yang melempar error |
| 8.5 | Segitiga sama sisi | Balikan `String`, lalu perbandingan dirapikan |
| 8.6 | Segitiga sama kaki | Tiga posisi sisi yang sama, lalu sisi diurutkan |
| 8.7 | Segitiga sembarang | Placeholder diganti nama jenis yang benar |
| 8.8 | Fitur tak terduga | Ketidaksamaan segitiga, tes lama ikut diperbaiki |
| 8.9 | Rangkuman | Aturan, manfaat, dan batas TDD |
| 8.10 | Kuis | Ujian modul, tidak masuk catatan ini |

Setelah modul ini kelas berlanjut ke Continuous Integration, Modularization, rangkuman kelas, lalu Ujian Akhir. Catatan ini berhenti di TDD.

## Kenapa tes ditulis lebih dulu

Menjalankan aplikasi dengan tangan masih masuk akal kalau kodenya pendek. Begitu kodenya panjang dan ada orang lain di tim, setiap perubahan butuh cara untuk tahu bagian lama tidak rusak. Mengklik seluruh aplikasi setiap kali menyimpan tidak bisa diandalkan.

TDD membalik urutan biasa. Pengujian yang gagal adalah alasan satu-satunya untuk menambah kode produksi. Pengujian yang sudah hijau adalah tanda fitur itu selesai. Satu fitur dikerjakan sampai hijau, baru fitur berikutnya.

Nama ini lahir dari Extreme Programming yang diperkenalkan Kent Beck pada 1996. Salah satu praktiknya: semua bagian perangkat lunak punya unit test, dan semuanya harus lulus sebelum fitur dirilis. Karena tes harus ada sebelum kode yang diujinya, praktik itu disebut *test-first programming*.

Tiga aturan dari Robert C. Martin, yang juga dirujuk lewat buku *Test-Driven iOS Development with Swift 4* karya Dominik Hauser:

1. Kode produksi hanya ditulis untuk meluluskan satu unit test yang sedang gagal.
2. Jangan menambah unit test baru selama masih ada tes yang gagal. Kode yang tidak bisa dikompilasi dihitung gagal.
3. Kode produksi yang ditulis hanya sebanyak yang dibutuhkan agar tes yang gagal itu menjadi lulus.

Akibat praktisnya: tes pertama hampir selalu gagal karena tipe atau fungsinya belum ada. Sedikit kode ditambahkan hanya supaya file tes itu sendiri bisa dikompilasi. Setelah itu kode produksi tetap kecil, karena yang boleh ditulis hanyalah yang membuat tes tersebut hijau. Kode yang tidak dipanggil tes tidak punya alasan untuk ada, jadi *dead code* lebih sulit menyelinap.

Manfaat yang ditekankan modul:

- Sebuah kode belum selesai sebelum unit test-nya lulus.
- Debug lebih terarah, karena tiap perilaku punya tes yang bisa dijalankan sendiri.
- Orang lain bisa menambah tes untuk kode yang bukan dia yang tulis, jadi pekerjaan bisa dibagi.
- Fitur baru langsung menunjukkan apakah perilaku lama rusak.
- Dampak perapian atau optimasi kelihatan pada tes yang sama.

Tes yang lulus bukan jaminan tidak ada bug sama sekali. Tes hanya menjaga skenario yang benar-benar ditulis. Modul 8.8 ada untuk menunjukkan lubang itu.

## Red, green, refactor

```mermaid
flowchart LR
  red["Red: tulis tes yang gagal"] --> green["Green: kode paling kecil agar lulus"]
  green --> refactor["Refactor: rapikan, tes tetap hijau"]
  refactor --> red
```

**Red.** Tulis pengujian untuk perilaku yang aplikasi butuhkan, meskipun fungsinya belum ada. Di Xcode kegagalan tampil sebagai berlian merah dengan tanda silang. Langkah ini wajib gagal. Tes yang langsung hijau tidak membuktikan apa-apa: bisa jadi tes itu selalu lulus, atau salah fungsi yang diuji.

**Green.** Tulis implementasi paling sederhana yang membuat tes itu lulus. Kode boleh terasa kaku atau belum bersih. Yang diukur pada langkah ini hanya kebenaran menurut tes, bukan keindahan.

**Refactor.** Duplikasi dihapus, nama diperjelas, struktur dirapikan. Perilaku tidak berubah. Tes dijalankan lagi dan harus tetap hijau. Kalau sebuah tes menjadi merah saat refactor, perapian itu mengubah perilaku dan harus dikembalikan. Langkah ini tidak dilewati. Sesudah kode terasa cukup jelas, baru kembali ke red untuk perilaku berikutnya.

Di rangkuman Dicoding ketiga langkah itu juga disebut *write the test*, *make it run*, dan *make it right*.

## Studi kasus: mengenali jenis segitiga

Latihan modul memakai proyek iOS baru bernama Triangle App, dengan target tes ikut dibuat. Kelas tesnya `TriangleAppTests`. Fungsi latihan `detectTriangle` menerima tiga panjang sisi dan mengembalikan nama jenis, atau melempar error bila masukan tidak membentuk segitiga.

Di artikel, fungsi itu hidup di dalam kelas tes sampai akhir latihan. `@testable import TriangleApp` sudah disiapkan. Pada aplikasi sungguhan, setelah tes hijau fungsi produksi dipindah ke target aplikasi. Tes tetap memanggilnya lewat impor itu. Memindahkan tidak mengubah aturan red-green-refactor.

### Use case sebelum kode

Use case di sini adalah alur yang terjadi ketika sistem mengerjakan sesuatu. Alur positif ditulis dulu: semua langkah dianggap berhasil.

1. Tiga panjang sisi diterima.
2. Jenisnya dikenali.
3. Pengenalan selesai.

Contoh yang dipakai modul untuk menyusun spesifikasi positif:

| Jenis | Contoh sisi | Balikan |
| --- | --- | --- |
| Sama sisi | `(1, 1, 1)` lalu di tes menjadi `(2, 2, 2)` | `Segitiga Sama Sisi` |
| Sama kaki | `(1, 1, 3)`, `(2, 4, 2)`, `(1, 2, 2)` | `Segitiga Sama Kaki` |
| Sembarang | `(1, 2, 3)`, `(3, 4, 5)`, `(6, 7, 8)` | `Segitiga Sembarang` |

Spesifikasi sama kaki dipecah menurut posisi sisi yang sama:

- `a` dan `b` sama, `c` berbeda
- `a` dan `c` sama, `b` berbeda
- `b` dan `c` sama, `a` berbeda

Alur negatif didapat dengan bertanya, di tiap langkah, kondisi apa yang membuatnya gagal.

- Salah satu sisi `0` atau negatif, yaitu panjang `< 1`, maka gagal.
- Salah satu sisi bukan bilangan bulat, maka gagal.

Langkah mengenali jenis belum punya kasus gagal tambahan pada artikel 8.3. Kasus itu baru muncul di 8.8. Modul memulai kode dengan spesifikasi yang sudah ada, bukan dengan menunggu spesifikasi sempurna.

Masukan non-integer tidak dites. Parameter fungsinya `Int`, jadi Xcode menolak string pada saat kompilasi. Tes hanya menutupi aturan yang tidak bisa dijaga oleh tipe.

### Siklus 1 — sisi tidak sah

Red. Tes menggambarkan masukan buruk sebelum fungsinya ada. Kompilasi gagal. Itu langkah merah yang sah.

```swift
func testInvalidInputSides() {
    XCTAssertThrowsError(try detectTriangle(-1, 2, 3)) { error in
        XCTAssertEqual(error as? TriangleError, TriangleError.invalidInput)
    }
}
```

Green. Yang ditambahkan hanya enum error dan pemeriksaan sisi pertama. Tes memakai `-1` pada sisi pertama, jadi pemeriksaan `sideA` saja sudah membuatnya lulus. Modul menekankan bahwa kode yang terasa terlalu sempit itu memang disengaja.

```swift
enum TriangleError: Error {
    case invalidInput
}

func detectTriangle(_ sideA: Int, _ sideB: Int, _ sideC: Int) throws {
    if sideA < 1 {
        throw TriangleError.invalidInput
    }
}
```

Tes lalu diperlebar agar ketiga sisi buruk ikut diuji, dan produksi mengikuti. Satu putaran per sisi, atau langsung satu tes dengan tiga sisi negatif. Modul memperbarui tes yang sama menjadi `detectTriangle(-1, -2, -3)` lalu menyederhanakan pemeriksaan.

```swift
func detectTriangle(_ sideA: Int, _ sideB: Int, _ sideC: Int) throws {
    for side in [sideA, sideB, sideC] where side < 1 {
        throw TriangleError.invalidInput
    }
}
```

Spesifikasi tertulisnya sisi `< 1` gagal, jadi `0` juga tidak sah. Pada artikel berikutnya cuplikan modul bergeser menjadi `side < 0`. Kalau cuplikan itu disalin mentah, sisi `0` lolos. Untuk latihan, patokannya spesifikasi: tolak panjang di bawah `1`.

### Siklus 2 — sama sisi

Red. Tes baru mengharapkan teks. Fungsi yang ada masih `throws` tanpa nilai balik, jadi tes gagal.

```swift
func testDetectEquilateralTriangle() {
    XCTAssertEqual(try detectTriangle(2, 2, 2), "Segitiga Sama Sisi")
}
```

Green. Tanda tangan menjadi `throws -> String`. Cabang sama sisi mengembalikan teks yang diharapkan. Cabang lain mengembalikan placeholder. Placeholder itu cukup, karena belum ada tes yang menuntut jenis lain.

```swift
func detectTriangle(_ sideA: Int, _ sideB: Int, _ sideC: Int) throws -> String {
    for side in [sideA, sideB, sideC] where side < 1 {
        throw TriangleError.invalidInput
    }

    if sideA == sideB && sideA == sideC && sideB == sideC {
        return "Segitiga Sama Sisi"
    } else {
        return "Bukan Segitiga Sama Sisi"
    }
}
```

Refactor. Tiga perbandingan itu berlebih. Kalau `a == b` dan `a == c`, maka `b == c` sudah ikut terbukti. Tes dijalankan lagi dan tetap hijau.

```swift
if sideA == sideB && sideA == sideC {
    return "Segitiga Sama Sisi"
}
```

Modul menantang apakah perbandingannya bisa menjadi satu. Jawabannya muncul setelah sisi diurutkan pada siklus berikutnya: bila array menaik dan elemen pertama sama dengan elemen terakhir, ketiganya sama.

### Siklus 3 — sama kaki

Red. Tes pertama modul memakai `(1, 2, 2)`. Fungsi yang ada jatuh ke placeholder, jadi hasilnya tidak sama dengan `Segitiga Sama Kaki`.

```swift
func testDetectIsoscelesTriangle() {
    XCTAssertEqual(try detectTriangle(1, 2, 2), "Segitiga Sama Kaki")
}
```

Green. Tambah satu cabang untuk “tepat dua sisi sama”. Sama sisi sudah ditangani lebih dulu, jadi cabang ini tidak menelan kasus tiga sisi sama.

```swift
if sideA == sideB && sideA == sideC {
    return "Segitiga Sama Sisi"
} else if sideA == sideB || sideA == sideC || sideB == sideC {
    return "Segitiga Sama Kaki"
} else {
    return "Bukan Segitiga Sama Kaki dan Segitiga Sama Sisi"
}
```

Refactor. Tiga perbandingan `||` itu mengikuti posisi sisi yang kebetulan sama. Mengurutkan sisi membuat pasangan yang sama saling berdampingan.

| Masukan | Setelah diurut | Pemeriksaan yang tersisa |
| --- | --- | --- |
| `(1, 2, 1)` | `(1, 1, 2)` | indeks 0 dan 1 sama |
| `(2, 1, 1)` | `(1, 1, 2)` | indeks 0 dan 1 sama |
| `(4, 1, 4)` | `(1, 4, 4)` | indeks 0 dan 1 beda, indeks 1 dan 2 sama |

Tes diperkaya dulu, lalu produksi diubah. Urutan ini penting: tes baru harus hijau pada kode lama, supaya pengurutan terbukti tidak mengubah hasil.

```swift
func testDetectIsoscelesTriangle() {
    XCTAssertEqual(try detectTriangle(1, 1, 2), "Segitiga Sama Kaki")
    XCTAssertEqual(try detectTriangle(1, 2, 1), "Segitiga Sama Kaki")
    XCTAssertEqual(try detectTriangle(1, 2, 2), "Segitiga Sama Kaki")
    XCTAssertEqual(try detectTriangle(2, 1, 2), "Segitiga Sama Kaki")
}
```

```swift
let sides = [sideA, sideB, sideC].sorted()

if sides[0] == sides[1] && sides[0] == sides[2] {
    return "Segitiga Sama Sisi"
} else if sides[0] == sides[1] || sides[1] == sides[2] {
    return "Segitiga Sama Kaki"
} else {
    return "Bukan Segitiga Sama Kaki dan Segitiga Sama Sisi"
}
```

### Siklus 4 — sembarang

Placeholder pada cabang terakhir sudah menyiapkan tempat untuk jenis ketiga. Tes untuk `(3, 4, 5)` bisa ditulis lebih dulu. Modul langsung mengganti teks placeholder menjadi `Segitiga Sembarang`, lalu menjalankan seluruh tes.

```swift
if sides[0] == sides[2] {
    return "Segitiga Sama Sisi"
} else if sides[0] == sides[1] || sides[1] == sides[2] {
    return "Segitiga Sama Kaki"
} else {
    return "Segitiga Sembarang"
}
```

`sides[0] == sides[2]` adalah jawaban tantangan di 8.5. Karena array sudah menaik, ujung yang sama memaksa nilai tengah sama.

Pada titik ini modul mencoret seluruh spesifikasi 8.3. Contoh awal seperti `(1, 1, 2)` dan `(1, 2, 3)` masih dianggap segitiga yang sah. Anggapan itu yang dibongkar langkah berikutnya.

### Siklus 5 — ketidaksamaan segitiga

Tes yang hijau hanya menjaga skenario yang tertulis. Tiga panjang positif dengan dua sisi sama belum tentu membentuk segitiga. Bila `1, 1, 2` digambar, dua sisi pendek hanya cukup menjadi garis lurus, bukan bidang segitiga.

Aturan ketidaksamaan: jumlah dua sisi mana pun harus lebih besar dari sisi ketiga.

```text
a + b > c
a + c > b
b + c > a
```

Contoh dari modul, memakai sisi 6 dan 10: sisi ketiga harus lebih dari `4` (`10 - 6`) dan kurang dari `16` (`10 + 6`).

Setelah ketiga sisi diurutkan menaik menjadi `x <= y <= z`, dua pembanding yang melibatkan sisi besar otomatis benar selama semua sisi positif. Yang tersisa satu syarat: `x + y > z`. Gagal bila `x + y <= z`.

Modul menambahkan dua kalimat spesifikasi: `a + b <= c` gagal, dan `c - b <= a` gagal. Kalimat kedua itu hanya setara dengan syarat yang sama bila sisi belum diurutkan dan `c` adalah sisi terpanjang. Setelah `sorted()`, pemeriksaan kedua `z - y <= x` justru benar untuk banyak segitiga yang sah. Contoh `(3, 4, 5)` menghasilkan `5 - 4 <= 3`. Cuplikan akhir di artikel menaruh pemeriksaan itu pada cabang `else`, sesudah sama kaki dikembalikan, sehingga `(3, 4, 5)` ikut terlempar dan `(1, 1, 2)` masih lolos sebagai sama kaki.

Urutan yang menjaga spesifikasi:

1. Tolak sisi di bawah `1`.
2. Urutkan.
3. Tolak bila dua sisi terpendek tidak lebih panjang dari sisi terpanjang.
4. Baru beri nama jenisnya.

Red untuk dua contoh modul. Keduanya gagal membentuk segitiga.

| Masukan | Urut | `x + y <= z` |
| --- | --- | --- |
| `(4, 1, 2)` | `(1, 2, 4)` | `3 <= 4` |
| `(5, 1, 3)` | `(1, 3, 5)` | `4 <= 5` |

```swift
func testInequalityTriangle() {
    XCTAssertThrowsError(try detectTriangle(4, 1, 2)) { error in
        XCTAssertEqual(error as? TriangleError, TriangleError.inequalityInput)
    }
    XCTAssertThrowsError(try detectTriangle(5, 1, 3)) { error in
        XCTAssertEqual(error as? TriangleError, TriangleError.inequalityInput)
    }
}
```

```swift
enum TriangleError: Error {
    case invalidInput
    case inequalityInput
}
```

Tes lama yang memakai `(1, 1, 2)`, `(1, 2, 1)`, dan `(2, 1, 2)` sekarang harus merah, karena `1 + 1 <= 2`. Itu bukan regresi yang disembunyikan. Contohnya memang bukan segitiga. Modul mengganti masukan sama kaki menjadi sisi yang lolos ketidaksamaan, dan menambah tes sembarang yang juga lolos.

| Tes | Masukan baru | Alasan |
| --- | --- | --- |
| Sama kaki | `(8, 8, 10)`, `(8, 10, 8)`, `(8, 10, 10)`, `(10, 8, 10)` | `8 + 8 > 10` |
| Sembarang | `(3, 4, 5)` | `3 + 4 > 5` |
| Sama sisi | `(2, 2, 2)` tetap | `2 + 2 > 2` |

`(1, 2, 2)` dari tes merah pertama sebenarnya sah (`1 + 2 > 2`). Yang tidak sah adalah pasangan sisi sama yang jumlahnya tidak melebihi sisi ketiga, seperti `(1, 1, 2)`.

### Bentuk akhir latihan

```swift
import XCTest
@testable import TriangleApp

final class TriangleAppTests: XCTestCase {
    func testInvalidInputSides() {
        XCTAssertThrowsError(try detectTriangle(-1, -2, -3)) { error in
            XCTAssertEqual(error as? TriangleError, TriangleError.invalidInput)
        }
        XCTAssertThrowsError(try detectTriangle(0, 2, 2)) { error in
            XCTAssertEqual(error as? TriangleError, TriangleError.invalidInput)
        }
    }

    func testDetectEquilateralTriangle() {
        XCTAssertEqual(try detectTriangle(2, 2, 2), "Segitiga Sama Sisi")
    }

    func testDetectIsoscelesTriangle() {
        XCTAssertEqual(try detectTriangle(8, 8, 10), "Segitiga Sama Kaki")
        XCTAssertEqual(try detectTriangle(8, 10, 8), "Segitiga Sama Kaki")
        XCTAssertEqual(try detectTriangle(8, 10, 10), "Segitiga Sama Kaki")
        XCTAssertEqual(try detectTriangle(10, 8, 10), "Segitiga Sama Kaki")
    }

    func testDetectScaleneTriangle() {
        XCTAssertEqual(try detectTriangle(3, 4, 5), "Segitiga Sembarang")
    }

    func testInequalityTriangle() {
        XCTAssertThrowsError(try detectTriangle(4, 1, 2)) { error in
            XCTAssertEqual(error as? TriangleError, TriangleError.inequalityInput)
        }
        XCTAssertThrowsError(try detectTriangle(5, 1, 3)) { error in
            XCTAssertEqual(error as? TriangleError, TriangleError.inequalityInput)
        }
    }
}
```

```swift
enum TriangleError: Error {
    case invalidInput
    case inequalityInput
}

func detectTriangle(_ sideA: Int, _ sideB: Int, _ sideC: Int) throws -> String {
    let sides = [sideA, sideB, sideC].sorted()
    if sides.contains(where: { $0 < 1 }) {
        throw TriangleError.invalidInput
    }
    if sides[0] + sides[1] <= sides[2] {
        throw TriangleError.inequalityInput
    }
    if sides[0] == sides[2] {
        return "Segitiga Sama Sisi"
    }
    if sides[0] == sides[1] || sides[1] == sides[2] {
        return "Segitiga Sama Kaki"
    }
    return "Segitiga Sembarang"
}
```

API tes yang dipakai latihan hanya dua: `XCTAssertEqual` untuk hasil yang diharapkan, dan `XCTAssertThrowsError` untuk jalur gagal. Di dalam penutup error, tipe error dicocokkan dengan `as?` supaya kasus yang salah tidak lolos sebagai error lain.

Jalankan lewat Product > Test, atau Command-U. Satu tes bisa dijalankan dari berlian di tepi fungsi tes.

## Yang dibawa dari rangkuman

Aturan pengujian yang disebut modul dari Extreme Programming:

- Semua kode punya unit test.
- Semua unit test lulus sebelum rilis.
- Begitu bug ketemu, tes untuk bug itu ditulis.
- Acceptance test dijalankan sering, dan hasilnya terlihat oleh tim.

Cara memakai TDD pada aplikasi, di luar latihan segitiga:

- Pahami dulu masalahnya. Pada latihan, itu use case positif, baru use case negatif.
- Tiap fitur baru datang bersama tes. Tes lama tetap dijalankan, jadi kerusakan perilaku lama ketahuan.
- Perubahan dan perapian dinilai oleh tes yang sama, bukan oleh ingatan.
- Jalur gagal ikut dites. Contoh di rangkuman: data gagal dimuat, tidak ada koneksi, dan pengguna mengisi formulir dengan nilai yang salah.

TDD pada modul ini adalah satu teknik, bukan satu-satunya bentuk pengujian. Rangkuman mengarah ke bacaan lanjutan tentang Behavior-Driven Development, termasuk Quick dan Nimble di iOS, plus perbedaan TDD, BDD, dan ATDD. Inti perbedaannya: TDD memakai unit test untuk mendorong desain kode; BDD memakai contoh perilaku yang dibaca seperti percakapan dengan pengguna. Keduanya tetap butuh tes otomatis yang dijalankan terus.

Bacaan yang ditunjuk modul, tanpa disalin ke sini:

- Robert C. Martin, *The Three Rules of TDD*
- Dominik Hauser, *Test-Driven iOS Development with Swift 4* (2017)
- Ray Wenderlich, *Test Driven Development Tutorial for iOS: Getting Started*
- Seri pengantar BDD, Quick & Nimble, dan perbandingan TDD, BDD, serta ATDD yang tercantum di artikel rangkuman

Artikel 8.8 juga menunjuk repositori latihan segitiga dan mengajak mengirim perbaikan lewat pull request. Cuplikan di atas sudah menaruh pemeriksaan ketidaksamaan sebelum penamaan jenis, dan menolak sisi di bawah `1`, supaya sesuai spesifikasi yang ditulis di 8.3 dan 8.8.
