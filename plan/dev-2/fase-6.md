# Fase 6 — Localization di modul Common

Tujuan: teks yang dipakai lebih dari satu modul dibaca dari bundle Common.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Localization.

String di dalam package tidak terbaca dari `Bundle.main`. Helper memakai bundle identifier Common, dan jatuh ke bundle pemanggil bila identifier tidak ketemu. Aplikasi utama ikut mengaktifkan bahasa Indonesia, karena framework mengikuti bahasa aplikasi utama. Key tidak boleh tampil mentah di layar. Hapus `.h` dan `.docc` bawaan package.

## Package

Buat `Packages/Common`. Produknya bernama `Common`. Tidak bergantung pada Alamofire, Realm, atau Core.

Tambahkan `Localizable.strings` untuk bahasa Inggris sebagai bahasa pengembangan dan bahasa Indonesia sebagai nilai yang dibaca pengguna. Target membership berkas string adalah Common.

Helper publik menerima key dan mengembalikan teks dari bundle Common. Bila bundle tidak ketemu, helper memakai bundle pemanggil.

Pindahkan teks bersama yang sekarang disalin di lebih dari satu layar, mulai dari kalimat memuat, gagal, dan coba lagi. Teks yang hanya milik satu fitur boleh tetap di modul fitur itu. Nama halaman, tombol, dan kalimat kosong tetap bahasa Indonesia.

Daftarkan bahasa Indonesia pada target aplikasi utama. Framework mengikuti bahasa aplikasi utama.

## Yang tidak berubah

- Tidak ada layar baru.
- Lima PNG di `Wireframe/` tidak diganti.

## Cek

1. Bangun dan jalankan di iPhone 16.
2. Keadaan memuat dan gagal masih menampilkan kalimat Indonesia.
3. Key localization tidak tampil mentah di layar.

## Selesai bila

Ada package Common yang berisi string table, dan minimal satu kalimat bersama di aplikasi diambil dari bundle itu.

## Belum dikerjakan

Gambar hubungan modul, CI, dan publikasi Core.

## Status pengerjaan

Selesai. Package Common menyimpan tabel Inggris dan Indonesia. Kalimat memuat, gagal, dan coba lagi dibaca dari bundle itu. Tes `MejaKotaTests` lulus. Di iPhone 16, keadaan memuat menampilkan "Memuat restoran...", kegagalan menampilkan "Restoran gagal dimuat. Periksa koneksi, lalu coba lagi." beserta "Coba Lagi", dan key tidak tampil mentah.
