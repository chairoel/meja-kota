# Fase 10 — Core dipakai dari GitHub

Tujuan: aplikasi dan modul lain mengambil Core dari repository GitHub, bukan dari folder lokal.

## Baca dulu

[materi-modularization.md](../materi-modularization.md), bagian Swift Package Manager.

Yang dipakai dari catatan itu: package berisi `Package.swift`, LICENSE MIT, tag semantic `1.0.0`, dan aplikasi menambah dependency up to next major dari tag itu. Bagian CocoaPods dan Carthage tidak dikerjakan. Jangan mengunci dependency Core ke branch `master`. Setelah URL terpasang, salinan lokal Core dihapus, sama seperti catatan yang menyuruh menghapus modul lokal yang sudah dipublikasikan.

## Repository modul

Minta URL repository publik yang akan menyimpan Core bila belum ada. Jangan menebak nama akun GitHub.

Isi repository adalah package Core dari `Packages/Core`, plus `LICENSE` MIT. `Package.swift` memakai iOS 18 dan tidak bergantung pada package lain.

Beri tag `1.0.0` yang menunjuk commit yang sama dengan isi package. Push branch utama dan tag.

## Proyek aplikasi

Ubah dependency Core pada Home, Detail, Favorite, dan target aplikasi dari path lokal menjadi URL repository itu. Rule dependency: up to next major, mulai `1.0.0`.

Hapus folder `Packages/Core` dari proyek aplikasi. Resolve package ulang.

Home, Detail, Favorite, dan Common tetap package lokal.

## Cek

1. Pastikan tidak ada sisa path `Packages/Core` di berkas package.
2. Jalankan `MejaKotaTests`.
3. Jalankan aplikasi di iPhone 16: daftar, detail, favorit, cari, dan tentang.
4. Push aplikasi. Run CI terakhir tetap lulus.

## Selesai bila

Core hanya diambil dari tag GitHub `1.0.0`. Folder `Packages/Core` tidak ada di proyek yang dikirim. Tautan repository Core siap ditulis di kolom Catatan.

## Belum dikerjakan

Arsip zip.

## Status pengerjaan

Selesai. Core diambil dari https://github.com/chairoel/meja-kota-core tag `1.0.0`, dengan aturan up to next major. Folder `Packages/Core` tidak ada di proyek. Home, Detail, Favorite, dan Common tetap lokal. Run CI untuk commit `2020fb3` lulus: https://github.com/chairoel/meja-kota/actions/runs/46410683327. Di iPhone 16, daftar, detail Melting Pot, hati favorit, cari `kafe`, dan tentang Chairul Amri berjalan.
