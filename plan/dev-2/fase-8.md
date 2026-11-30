# Fase 8 — CI build lulus

Tujuan: commit yang didorong ke GitHub membangun aplikasi di GitHub Actions, dan proses terakhir berstatus lulus.

## Baca dulu

[materi-ci.md](../materi-ci.md), bagian Alur, Scheme harus ikut terunggah, Menjalankan build, dan Badge di README.

Alur yang dipakai dari catatan itu: kode ada di Git, scheme di-share, lalu mesin CI mengompilasi. Codemagic dan `codemagic.yaml` tidak dipasang. Tahap yang sama dijalankan GitHub Actions karena tautannya publik.

Tiga penyebab gagal di catatan itu tetap dicek: simulator yang diminta tidak ada di image, nama project atau scheme tidak sama, dan `xcshareddata` tidak ada di GitHub. Jangan menyalin destination `iPhone 12 Pro Max` dengan iOS 16.1.

Tambahkan badge status workflow di README repository. Badge tidak menggantikan tautan run di kolom Catatan. Token GitHub tidak ditulis di berkas workflow.

## Sebelum workflow

1. Bila proyek belum punya remote GitHub, berhenti dan minta URL repository kepada pengguna. Jangan membuat repository baru tanpa diminta.
2. Share scheme `MejaKota`. Buka Manage Schemes, lepas centang Shared, pasang kembali, lalu commit folder `xcshareddata`.
3. Pastikan nama scheme pada workflow sama dengan nama scheme Xcode.

## Workflow

Tambahkan workflow GitHub Actions untuk macOS. Perintahnya membangun skema `MejaKota` untuk simulator, dengan penandatanganan dimatikan.

Jangan menyalin destination latihan kelas `iPhone 12 Pro Max, OS=16.1`. Pilih simulator iPhone yang benar-benar ada di image runner, dengan iOS 18 atau yang lebih baru. Deployment target proyek tetap 18.0.

Bila image runner tidak memuat Xcode yang mampu membuka proyek ini, catat nama image dan versi Xcode yang gagal di status fase. Jangan menurunkan deployment target untuk memaksa lulus.

## Cek

1. Push branch yang berisi workflow dan scheme yang di-share.
2. Buka halaman Actions untuk commit itu.
3. Run terakhir berwarna lulus.

Aplikasi yang jalan di laptop tidak menggantikan status ini.

## Selesai bila

Run CI terakhir untuk commit yang didorong berstatus lulus, dan tautan run itu bisa dibuka tanpa login Codemagic.

## Belum dikerjakan

Tes dan SwiftLint di CI, publikasi Core, serta arsip.

## Status pengerjaan

Selesai. Run terakhir untuk commit `c892f7b` berstatus lulus: https://github.com/chairoel/meja-kota/actions/runs/46395637133. Scheme `MejaKota` yang sudah di-share dibangun di image `xcode-27` untuk simulator iPhone 17, iOS 27.0, tanpa sertifikat. Deployment target tetap 18.0. Badge ada di README repository.
