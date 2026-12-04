# Rencana submission akhir per fase

Langkah kerja untuk [submission-akhir.md](../submission-akhir.md). Tiap fase juga memakai catatan materi kelas:

- [materi-modularization.md](../materi-modularization.md)
- [materi-ci.md](../materi-ci.md)
- [materi-tdd.md](../materi-tdd.md)

Keputusan produk submission awal tetap di [keputusan.md](../keputusan.md). Syarat submission awal tetap di [kriteria.md](../kriteria.md). Kontrak data ada di [api-restaurant.md](../api-restaurant.md).

Satu berkas, satu fase. Kerjakan berkas yang paling awal yang belum selesai, lalu berhenti. Fase submission awal di [dev/](../dev/README.md) sudah selesai dan tidak diulang.

| Fase | Berkas | Hasil yang terlihat |
|---|---|---|
| 1 | [fase-1.md](fase-1.md) | Package Core lokal, aplikasi tetap berjalan |
| 2 | [fase-2.md](fase-2.md) | Daftar dan pencarian pindah ke modul Home |
| 3 | [fase-3.md](fase-3.md) | Detail pindah ke modul Detail |
| 4 | [fase-4.md](fase-4.md) | Favorit pindah ke modul Favorite |
| 5 | [fase-5.md](fase-5.md) | Aplikasi utama hanya merakit layar |
| 6 | [fase-6.md](fase-6.md) | Teks bersama lewat modul Common |
| 7 | [fase-7.md](fase-7.md) | Gambar hubungan modul |
| 8 | [fase-8.md](fase-8.md) | CI build lulus |
| 9 | [fase-9.md](fase-9.md) | CI menjalankan tes dan SwiftLint |
| 10 | [fase-10.md](fase-10.md) | Core dipakai dari GitHub |
| 11 | [fase-11.md](fase-11.md) | Arsip bila diminta |

## Keputusan pengerjaan

- Dependency manager tetap Swift Package Manager. Jangan menambah CocoaPods atau Carthage.
- Package lokal diletakkan di `Packages/`, sejajar dengan `MejaKota.xcodeproj`. Jangan menaruh package di dalam `MejaKota/` karena folder itu tersinkron ke target aplikasi.
- Core memuat model domain bersama dan protocol generik. Core tidak mengimpor Alamofire, Realm, atau SwiftUI.
- Home memuat daftar dan pencarian. Keduanya satu layar.
- Detail tidak mengimpor Favorite. Kontrak tombol hati ada di Core. Aplikasi utama yang menyuntikkan implementasinya.
- Favorite tidak mengimpor Home atau Detail.
- About, tab, dan `AppContainer` tetap di target aplikasi.
- Modul yang dipublikasikan adalah Core. Home, Detail, Favorite, dan Common tetap lokal.
- Alat CI untuk rangkaian ini adalah GitHub Actions, karena tautan dan badge-nya bisa dibuka reviewer tanpa akun Codemagic.
- Tidak ada fitur layar baru. Lima PNG lo-fi submission awal tetap berlaku. Gambar hubungan modul ditambah sebagai berkas terpisah.
- Latihan CocoaPods, Carthage, dan Codemagic di catatan materi dibaca sebagai pembanding. Rangkaian ini tidak memasang ketiganya.
- Saat membuat package, hapus berkas `.h` dan `.docc` bawaan. Tipe yang dipakai modul lain atau aplikasi utama `public`.
- Jangan menyalin sumber TheMealsApp atau Triangle App ke dalam Meja Kota.

## Materi yang dipakai tiap fase

| Fase | Bacaan |
|---|---|
| 1 | `materi-modularization.md`: Clean Architecture di dalam modul, Package Core, dan rangkuman tentang `public` |
| 2 | `materi-modularization.md`: Siapa yang boleh memanggil siapa, dan pola pindah data pada Package Category |
| 3 | `materi-modularization.md`: Navigasi antar modul. Detail tidak mengimpor Favorite |
| 4 | `materi-modularization.md`: Package Category untuk locale. Hapus aplikasi dari simulator karena kelas Realm pindah modul |
| 5 | `materi-modularization.md`: Aplikasi utama pada studi kasus The Meals |
| 6 | `materi-modularization.md`: Localization |
| 7 | `materi-modularization.md`: Dua pendekatan, dan gambar hubungan modul di rangkuman |
| 8 | `materi-ci.md`: Alur, scheme yang di-share, penyebab build gagal, dan badge. Alatnya GitHub Actions |
| 9 | `materi-ci.md`: tes pada alur CI. `materi-tdd.md`: tes yang gagal tidak dihapus |
| 10 | `materi-modularization.md`: Swift Package Manager. Bukan bagian CocoaPods atau Carthage |
| 11 | `submission-akhir.md`: berkas yang dikirim dan kolom Catatan |

## Sebelum mulai satu fase

1. Baca berkas fase itu sampai selesai, termasuk bagian Baca dulu.
2. Baca ulang bagian materi yang disebut di tabel di atas.
3. Baca ulang [submission-akhir.md](../submission-akhir.md) bila fase itu menyentuh syarat capstone.
4. Baca ulang [keputusan.md](../keputusan.md) bila fase itu menyentuh injection, layer, atau data.
5. Jalankan tes `MejaKotaTests` bila fase itu memindahkan use case atau repository.
6. Jalankan di simulator iPhone 16 bila fase itu mengubah target atau package. Lihat [lingkungan.md](../lingkungan.md).

## Setelah satu fase

Tulis statusnya menjadi "selesai" plus satu kalimat bukti di berkas fase dan di tabel bawah. Jelaskan ke pengguna, dalam bahasa Indonesia:

- fase yang selesai
- berkas yang berubah
- cara mencoba di simulator
- butir submission akhir yang baru terpenuhi

Fase berikutnya tidak dikerjakan pada giliran yang sama.

## Status pengerjaan

| Fase | Status |
|---|---|
| 1 | Selesai. Package Core lokal terpasang, daftar API tetap tampil, tes domain lulus. |
| 2 | Selesai. Daftar dan pencarian pindah ke modul Home. Kata kafe mengganti daftar, kata kosong mengembalikan daftar, tes lulus. |
| 3 | Selesai. Detail pindah ke modul Detail. Melting Pot terbuka dari id, hati menambah dan menghapus favorit, tes lulus. |
| 4 | Selesai. Favorit dan Realm pindah ke modul Favorite. Tes lulus, dan alur hati Melting Pot di iPhone 16 berjalan. |
| 5 | Selesai. Aplikasi utama hanya merakit layar dan About. Daftar, cari, detail, hati, favorit kosong, dan tentang berjalan di iPhone 16. Tes lulus. |
| 6 | Selesai. Teks bersama ada di modul Common. Memuat, gagal, dan coba lagi tetap bahasa Indonesia di iPhone 16. Tes lulus. |
| 7 | Selesai. Gambar kotak dan panah ada di `Wireframe/modul.png`. Lima PNG layar tidak diganti. |
| 8 | Selesai. Build GitHub Actions lulus: https://github.com/chairoel/meja-kota/actions/runs/46395637133. |
| 9 | Selesai. Tes dan SwiftLint lulus di CI: https://github.com/chairoel/meja-kota/actions/runs/46402662176. |
| 10 | Selesai. Core diambil dari GitHub tag 1.0.0. CI lulus: https://github.com/chairoel/meja-kota/actions/runs/46410683327. |
| 11 | Selesai. `MejaKota-Submission-Akhir.zip` di folder induk terbuka menjadi satu folder proyek. Salinan itu berhasil di-build untuk iPhone 16. |
