# Lingkungan laptop

Dicek 23 November 2026.

## Siap dipakai

- Xcode 27.0 (27A266a) di `/Applications/Xcode.app`
- Swift 6.4 (swiftlang-6.4.0.34.1)
- Git ada

Daftar simulator tidak bisa dibaca ulang pada pengecekan ini karena CoreSimulator menolak koneksi dari sandbox. Pengecekan Rak Gim pada laptop yang sama, 31 Oktober 2026, memakai simulator iPhone 16 dengan iOS 18.3. Target deployment fase 1 tetap iOS 18.0 supaya cocok dengan simulator itu.

Saat menjalankan aplikasi, pilih iPhone 16. iPhone 16 Pro memakai runtime yang sama, jadi boleh dipakai bila iPhone 16 tidak sedang dipilih.

## Bentuk proyek

- Sumber aplikasi disinkronkan dari folder `MejaKota/`, sejajar dengan `MejaKota.xcodeproj`
- Catatan agent tetap di `plan/` pada workspace kelas
- Berkas markdown yang masuk ke folder sumber bisa ikut target
- Repositori Git tidak wajib. Jangan commit kecuali pengguna meminta

## Package

Ditambahkan pada fase 3 lewat Swift Package Manager, versi rilis stabil yang ditawarkan Xcode:

- Alamofire, `https://github.com/Alamofire/Alamofire`
- RealmSwift, `https://github.com/realm/realm-swift`
- Swinject, `https://github.com/Swinject/Swinject`

Catat versi yang ter-resolve ke status fase 3. Jangan memakai cabang `master` yang bergerak.

## Risiko build di mesin reviewer

Proyek dibuat Xcode 27. Menurunkan deployment target ke iOS 18.0 membuat aplikasi berjalan di simulator iOS 18. Format proyek Xcode 27 tetap bisa gagal dibuka di Xcode yang jauh lebih lama. Jangan menjanjikan bahwa target 18.0 membuat proyek terbuka di setiap Xcode.

SwiftLint dipasang sebagai Run Script. Bila `swiftlint` tidak ada di mesin reviewer, skrip keluar dengan kode 0 setelah menulis peringatan.
