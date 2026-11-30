# Continuous Integration

Catatan belajar dari modul 9 kelas Menjadi iOS Developer Expert. Isinya disusun ulang supaya bisa diikuti tanpa membuka setiap artikel. Kuis modul (9.9) tidak dicatat.

Modul ini 175 menit: 8 artikel lalu 1 kuis. Yang dibahas di sini artikel 9.1 sampai rangkuman 9.8. Latihannya meneruskan Triangle App dari modul TDD.

| Kode | Artikel | Inti |
| --- | --- | --- |
| 9.1 | Pengantar Continuous Integration | CI menyatukan kode dan menjalankan tes; CD merilis hasilnya |
| 9.2 | Tool untuk Continuous Integration | Jenkins, CircleCI, Travis CI, GitLab CI, GitHub Actions, Codemagic |
| 9.3 | Alur Continuous Integration | Version control, konfigurasi, compile, tes, deploy |
| 9.4 | Latihan dengan Codemagic | Triangle App diuji di server, bukan hanya di Xcode |
| 9.5 | Menghubungkan project dengan GitHub | Akun, token, repository publik, scheme yang di-share |
| 9.6 | Menghubungkan project ke Codemagic | `codemagic.yaml` di root repository |
| 9.7 | Menjalankan Codemagic | Build branch `main`, centang hijau, badge di README |
| 9.8 | Rangkuman | Empat tahap singkat: version control, build, testing, deployment |
| 9.9 | Kuis | Ujian modul, tidak masuk catatan ini |

## CI dan CD

Sesudah kode ditulis, yang menentukan apakah aplikasi layak dirilis adalah tes yang lulus. Bug yang baru ketahuan di App Store mahal: rating turun untuk kerja yang sudah berbulan-bulan.

CI/CD adalah bagian pekerjaan DevOps. Modul memecahnya menjadi dua.

**Continuous Integration** adalah proses memasukkan kode ke version control, lalu menjalankan pengujian secara otomatis. Kesalahan ketahuan saat push, bukan saat pengguna membuka aplikasi. Bila tes lulus, project bisa di-build. Untuk iOS, hasil rilis yang disebut modul adalah berkas IPA.

**Continuous Deployment** berjalan sesudah integrasi berhasil. Aplikasi di-build lalu dirilis otomatis, contohnya ke App Store.

Rangkuman memakai Continuous Deployment dan Continuous Delivery untuk gagasan yang sama: perubahan yang sudah diterima di repository masuk ke production secara otomatis setelah tes otomatis, supaya versi baru sampai ke pengguna tanpa menunggu giliran manual. Pada latihan, yang benar-benar dikerjakan baru sisi CI: tes dan build debug. Unggah ke App Store tidak ada di codelab.

Tanpa CI/CD, testing, building, dan publish dikerjakan tangan. Manfaat yang didaftar modul:

- Tes manual yang mudah terlupa karena faktor manusia berkurang.
- Setiap push memeriksa apakah fitur yang ada masih berjalan.
- Error ketahuan lebih awal.
- Delivery ke production lebih cepat.
- Konflik saat merge lebih mudah dilacak karena penggabungan terjadi sering dan dalam potongan kecil.
- Branch utama tetap dalam keadaan bisa dijalankan.
- Build terakhir yang sukses tersimpan, jadi ada titik banding saat build berikutnya gagal.

Martin Fowler menulis artikel Continuous Integration yang ditunjuk modul, dan Wikipedia punya entri dengan nama yang sama.

## Alat yang diperkenalkan

Setiap alat punya batas: ada yang gratis untuk open source, ada yang berbayar, dan ada yang hanya hidup di satu hosting Git. Modul menyuruh memilih sesuai kebutuhan, bukan menghafal satu pemenang.

| Alat | Cara pakai yang ditekankan modul |
| --- | --- |
| Jenkins | Open source, ditulis dengan Java, lebih dari 300 plugin. Cocok untuk project besar yang perlu kustom dalam. Server disiapkan sendiri. |
| CircleCI | Bisa di server sendiri atau di hosting mereka. Konfigurasi YAML, image Docker siap pakai, terhubung cepat ke GitHub dan Bitbucket. Disebut cocok untuk pemula. |
| Travis CI | Terhubung cepat ke GitHub. Daftar tool menyebutnya gratis untuk project open source. Bagian latihan menyebut ada vendor sejenis yang berbayar, dengan Travis sebagai contoh. |
| GitLab CI | Sudah termasuk di GitLab, jadi penyiapannya pendek. Konfigurasi YAML. Hanya untuk repository GitLab. |
| GitHub Actions | Sudah termasuk di GitHub. Konfigurasi YAML. Action orang lain bisa dipakai seperti memakai repository. Hanya untuk GitHub. |
| Codemagic | CI/CD yang diarahkan ke aplikasi mobile, iOS dan Android. Bisa mengelompokkan konfigurasi, terhubung ke layanan lain, dan mengotomatiskan pengiriman. |

Perbandingan yang ditunjuk modul: *Comparison of continuous integration software* di Wikipedia, dan daftar StackShare untuk continuous integration.

Latihan memilih Codemagic karena dinilai mudah untuk pemula dan project-nya aplikasi iOS. Modul juga mengatakan Codemagic bukan kewajiban. Vendor lain bisa dipakai.

## Alur

Artikel alur menuliskan urutan ini:

1. Hubungkan project ke version control: GitHub, GitLab, atau Bitbucket.
2. Buat konfigurasi CI di repository.
3. Ubah kode.
4. Commit dan push.
5. Alat CI mengompilasi kode.
6. Alat CI menjalankan tes, unit test maupun integration test.
7. Bila tes berhasil, deploy. Untuk iOS, modul menyebut hasilnya IPA.

```mermaid
flowchart LR
  vcs["Version control"] --> config["Konfigurasi CI"]
  config --> push["Commit dan push"]
  push --> build["Compile"]
  build --> test["Tes"]
  test --> deploy["Deploy"]
```

Rangkuman menaruh perubahan kode dan commit sebelum berkas konfigurasi dibuat. Kedua urutan itu berakhir di compile, tes, lalu deploy. Ringkasan satu barisnya: version control, build, testing, deployment.

Codelab mempersempit alur menjadi:

`publish ke GitHub → konfigurasi Codemagic → commit dan push → baca hasil`

Project yang dipakai adalah Triangle App dari latihan TDD. Sumber unduhan modul: [LatihanTDD](https://github.com/dicodingacademy/a209-ios-expert-labs/tree/master/LatihanTDD). Hasil akhir yang mereka publikasikan: [a209-iOS-expert-LatihanCI](https://github.com/dicodingacademy/a209-iOS-expert-LatihanCI).

Dasar Git yang dirujuk modul adalah kelas gratis [Belajar Dasar Git dengan GitHub](https://www.dicoding.com/academies/317).

## Menghubungkan Xcode ke GitHub

Akun GitHub harus sudah ada. Di Xcode, buka Settings (di Xcode lama namanya Preferences), tab Accounts, tombol tambah, pilih GitHub, lalu Continue. Xcode meminta username atau email, dan token.

Token dibuat di GitHub: Settings, Developer settings, Personal access tokens, buat token baru. Hak akses yang diminta modul:

- `admin:public_key`
- `repo`
- `write:discussion`
- `user`

Token itu rahasia. Ia hanya dimasukkan ke akun Xcode lewat Sign In. Jangan menulisnya di `codemagic.yaml` atau meng-commit-nya.

Salinan LatihanTDD masih membawa histori Git dari `dicodingacademy/a209-ios-expert-labs`. Repository latihan harus milik akun sendiri.

1. Keluarkan folder project dari repo induk itu, atau hapus folder `.git` di dalamnya. Modul juga menyarankan mengganti nama `LatihanTDD` menjadi `LatihanCI`.
2. Di navigator source control, tulisan harus menjadi `No Git Repositories`.
3. Menu Source Control, New Git Repositories. Centang project ini, lalu Create. Repository ini masih lokal.

Remote GitHub dibuat dengan salah satu cara berikut.

**Remote baru dari Xcode.** Control-klik nama project, pilih New Remote. Isi formulirnya. Visibility harus Public, karena modul menyatakan alat CI baru mendeteksi repository itu bila publik. Create.

**Remote yang sudah ada.** Pilih Add Existing Remote, tempel URL Git repository yang sudah dibuat di GitHub, lalu Source Control, Push.

Unggahan berhasil bila project terlihat di halaman GitHub akun sendiri.

Xcode di latihan ini dipakai sebagai klien Git: clone, push, pull, plus Version Editor dan Source Control. Version Editor membandingkan dua versi berkas, log commit, dan jejak perubahan. Source Control mengurus branch dan merge.

## Scheme harus ikut terunggah

Codemagic menjalankan CI lewat scheme Xcode. Scheme bawaan tidak ikut ke Git sampai di-share.

1. Klik nama scheme TriangleApp di toolbar, pilih Manage Schemes.
2. Hilangkan centang Shared, pasang kembali, lalu Close. Itu cara modul memaksa berkas scheme tertulis.
3. Buka navigator source control. Harus muncul folder `xcshareddata`.
4. Source Control, Commit. Centang `xcshareddata`, isi pesan, centang Push to remote, lalu Commit and Push.

Build gagal bila folder `xcshareddata` tidak ada di GitHub. Itu salah satu dari tiga penyebab gagal yang disebut di akhir latihan.

## Codemagic

Daftar di [codemagic.io/start](https://codemagic.io/start/) lewat tombol Sign up, lalu pilih GitHub. GitHub meminta email dan kata sandi, kemudian izin aplikasi. Setujui lewat Authorize Codemagic CI/CD.

Halaman Codemagic menampilkan "Welcome onboard!". Get started.

1. Sumber repository: GitHub. Next: Install App.
2. Di GitHub, Install & Authorize. Bila pilihannya Only select repositories, repository Triangle App harus masuk daftar yang dipilih.
3. Pilih repository itu, tipe project iOS App, lalu Finish: Add application.
4. Enter builder mode. Tempel konfigurasi di bawah, sesuaikan empat nilai, Save changes.
5. Download edited file. Unggah berkas itu ke root repository lewat Add file, Upload file di GitHub, atau commit dari Xcode. Nama berkasnya `codemagic.yaml`.
6. Kembali ke Codemagic. Berkas itu muncul di halaman aplikasi.

Empat nilai yang wajib disesuaikan:

| Kunci | Isi pada latihan | Arti |
| --- | --- | --- |
| `XCODE_PROJECT` | `TriangleApp.xcodeproj` | Nama project Xcode |
| `XCODE_SCHEME` | `TriangleApp` | Nama scheme yang di-share |
| `destination` | iPhone 12 Pro Max, OS 16.1 | Simulator yang dipakai `xcodebuild` |
| `recipients` | email sendiri | Penerima surel status build |

Artikel mengisi `recipients` dengan alamat contoh. Ganti dengan email sendiri. Spasi di YAML bermakna. Modul memperingatkan bahwa menambah atau mengurangi spasi membuat konfigurasi error. Kalau berkas diunduh dari builder, pertahankan lekuk barisnya.

```yaml
workflows:
  ios-project-debug: # workflow ID
    name: iOS debug # workflow name
    environment:
      xcode: latest
      cocoapods: default
      vars:
        XCODE_PROJECT: "TriangleApp.xcodeproj"
        XCODE_SCHEME: "TriangleApp"
    scripts:
      - name: Run tests
        script: |
          xcodebuild \
          -project "$XCODE_PROJECT" \
          -scheme "$XCODE_SCHEME" \
          -sdk iphonesimulator \
          -destination 'platform=iOS Simulator,name=iPhone 12 Pro Max,OS=16.1' \
          clean build test CODE_SIGN_IDENTITY="" CODE_SIGNING_REQUIRED=NO
      - name: Build debug app
        script: |
          xcodebuild build -project "$XCODE_PROJECT" \
          -scheme "$XCODE_SCHEME" \
          CODE_SIGN_IDENTITY="" CODE_SIGNING_REQUIRED=NO CODE_SIGNING_ALLOWED=NO
    artifacts:
      - $HOME/Library/Developer/Xcode/DerivedData/**/Build/**/*.app
    publishing:
      email:
        recipients:
          - you@example.com
```

Arti bagian yang dijalankan server:

- `xcode: latest` dan `cocoapods: default` memilih image build.
- Skrip pertama membersihkan, membangun, dan mengetes di simulator. `CODE_SIGN_IDENTITY=""` dan `CODE_SIGNING_REQUIRED=NO` membuat build ini tidak meminta sertifikat tanda tangan.
- Skrip kedua membangun aplikasi debug dengan penandatanganan dimatikan (`CODE_SIGNING_ALLOWED=NO`).
- `artifacts` menyimpan berkas `.app` di DerivedData.
- `publishing.email` mengirim status build.

`ios-project-debug` adalah workflow ID. Nama yang dipilih saat menjalankan build adalah `iOS debug`.

Destination di artikel adalah iPhone 12 Pro Max dengan iOS 16.1. Image `xcode: latest` tidak selamanya masih menyediakan pasangan itu. Artikel 9.7 menaruh "versi iOS dan iPhone tidak tersedia" sebagai penyebab build gagal yang pertama. Untuk project lain, destination harus simulator yang ada di image itu, dan OS-nya tidak boleh lebih rendah dari deployment target project. Meja Kota memakai iOS 18, jadi string simulator latihan Triangle App tidak bisa disalin mentah ke project ini.

## Menjalankan build

1. Di halaman aplikasi Codemagic, Start new build.
2. Build branch, pilih branch `main`, workflow `iOS debug`, Start new build.
3. Tunggu sampai selesai. Build yang lulus menampilkan hasil CI yang berhasil.
4. Commit yang sama di GitHub mendapat centang hijau. Centang itu adalah status Codemagic.

Log job menyimpan jejak build sampai pengujian. Artikel menunjukkan unit test project dalam keadaan passed. Log yang sama juga memuat UI test bila project punya tes itu.

Build gagal bila salah satu ini terjadi:

- versi iOS atau nama iPhone di `destination` tidak ada di image,
- `XCODE_PROJECT` atau `XCODE_SCHEME` tidak sama dengan nama di Xcode,
- folder `xcshareddata` tidak terunggah.

Setiap perubahan kode bisa dijalankan ulang dengan build yang sama, supaya GitHub tidak hanya menyimpan kode tetapi juga hasil tesnya.

## Badge di README

Agar status terlihat di halaman repository, modul menambahkan badge ke `README.md` lewat Add a README.

```markdown
[![Codemagic build status](https://api.codemagic.io/apps/<app-id>/<workflow-id>/status_badge.svg)](https://codemagic.io/apps/<app-id>/<workflow-id>/latest_build)
```

`<app-id>` ada di URL halaman project Codemagic. `<workflow-id>` adalah ID di `codemagic.yaml`, pada latihan `ios-project-debug`. Commit berkas README itu. Badge di halaman repo menunjukkan status build terakhir.

## Yang dibawa dari rangkuman

- CI menyatukan kode para pengembang di version control secara otomatis. Yang ikut berjalan biasanya tes, lint, dan analisis, supaya kode baru tidak merusak kode yang sudah ada.
- Version control adalah alat yang mencatat perubahan kode sumber.
- CD menerapkan perubahan yang lolos tes ke production secara otomatis.
- Alat pada modul: Jenkins, CircleCI, Travis CI, GitLab CI, GitHub Actions, dan Codemagic.
- Tahap singkatnya: version control, build, testing, deployment.

Dokumentasi yang ditunjuk di akhir latihan:

- [Building a native iOS app](https://docs.codemagic.io/yaml-quick-start/building-a-native-ios-app/)
- [Welcome to Codemagic](https://docs.codemagic.io/getting-started/about-codemagic/)
- [Common iOS issues](https://docs.codemagic.io/troubleshooting/common-ios-issues/)
