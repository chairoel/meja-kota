# Fase 9 — CI menjalankan tes dan SwiftLint

Tujuan: workflow yang sudah lulus juga menjalankan tes dan pemeriksaan gaya kode.

## Baca dulu

[materi-ci.md](../materi-ci.md), bagian Alur, pada langkah testing. [materi-tdd.md](../materi-tdd.md), bagian Red, green, refactor dan Yang dibawa dari rangkuman.

Tes `MejaKotaTests` yang sudah ada adalah tes business logic. Tes yang gagal setelah pemindahan modul diperbaiki di kode produksi. Jangan menghapus tes agar CI hijau, dan jangan menulis tes yang selalu lulus. Perilaku baru, bila ada, mengikuti red, green, lalu refactor. Latihan segitiga tidak dibuat di proyek ini.

## Tambahan pada workflow fase 8

- Jalankan `MejaKotaTests` pada simulator yang sama dengan build.
- Jalankan SwiftLint. Aturan yang dimatikan di `.swiftlint.yml` tidak ditambah pada fase ini.
- Simpan hasil tes sebagai artifact workflow bila runner mendukungnya.

Code coverage boleh diaktifkan pada perintah `xcodebuild test`. Codecov tidak wajib bila laporan tes sudah terlihat di log Actions. SwiftLint pada workflow ini memenuhi analisis code style.

## Cek

1. Push perubahan workflow.
2. Run terakhir lulus, dan lognya memuat tes yang lulus serta SwiftLint.
3. Bila SwiftLint gagal, perbaiki kode yang diperingatkan. Jangan mematikan aturan hanya agar CI hijau.

## Selesai bila

Satu run CI terakhir lulus untuk build, tes, dan SwiftLint. Tautan run itu yang nanti ditulis di kolom Catatan.

## Belum dikerjakan

Publikasi Core dan arsip.

## Status pengerjaan

Selesai. Run terakhir untuk commit `84ff9b1` lulus: https://github.com/chairoel/meja-kota/actions/runs/46402662176. Langkah Test, unggah hasil tes, dan SwiftLint 0.65.1 berhasil pada simulator iPhone 17 iOS 27.0, sama dengan build. Aturan yang dimatikan di `.swiftlint.yml` tidak ditambah.
