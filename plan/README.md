# Meja Kota — berkas untuk agent

Baca folder ini sebelum mengubah proyek. Keputusan submission sudah dikunci di sini. Jangan menelusuri ulang tema, API, atau nama aplikasi kecuali berkas ini sudah tidak sesuai dengan kode.

Urutan baca:

1. [keputusan.md](keputusan.md) — apa yang sudah dipilih
2. [kriteria.md](kriteria.md) — syarat lulus, alasan ditolak, dan saran nilai
3. [rencana.md](rencana.md) — urutan pengerjaan
4. [dev/](dev/README.md) — langkah kerja submission awal, fase 1–15
5. [api-restaurant.md](api-restaurant.md) — bentuk data yang dipakai
6. [lingkungan.md](lingkungan.md) — Xcode, simulator, dan batas laptop ini
7. [submission-akhir.md](submission-akhir.md) — ketentuan capstone setelah submission awal
8. [dev-2/](dev-2/README.md) — langkah kerja submission akhir, fase 1–11

Revisi reviewer dikerjakan satu butir setelah diminta, dari berkas ini:

- [revisi-reviewer.md](revisi-reviewer.md) — sembilan komentar pada submission awal. Semua selesai.
- [revisi-reviewer-2.md](revisi-reviewer-2.md) — delapan komentar pada submission modular. Belum dikerjakan.

## Lokasi

Workspace Cursor dan root proyek Xcode adalah folder yang sama.

```text
Menjadi iOS Developer Expert/          workspace Cursor dan root proyek Xcode
  .cursor/                            aturan dan skill
  plan/                               berkas agent, jangan dimasukkan ke zip
    dev/                              langkah kerja submission awal
    dev-2/                            langkah kerja submission akhir
  MejaKota.xcodeproj
  MejaKota/                           sumber aplikasi, tersinkron ke target
  MejaKotaTests/                      dibuat pada fase 1
  Wireframe/                          dibuat pada fase 2, ikut di-zip
  .swiftlint.yml                      dibuat pada fase 3
```

`plan/` tidak diletakkan di dalam folder sumber `MejaKota/` karena grup itu tersinkron ke target aplikasi. Markdown yang masuk ke folder sumber itu bisa ikut terpasang ke aplikasi.

Aturan dan skill Cursor ada di `.cursor/` pada workspace ini. Isi panjangnya tetap di `plan/`.

## Aturan dan skill

Aturan di `.cursor/rules/` selalu berlaku dan ditulis dalam bahasa Inggris: submission, struktur folder, gaya Swift, tampilan, bahasa kode, dan arsitektur. Skill `implement-meja-kota-submission` dipakai saat mengerjakan fase berikutnya. Skill `review-meja-kota-submission` dipakai saat meninjau kesiapan kirim. Skill `package-meja-kota-submission` dipakai saat memilih berkas yang ikut di-zip.

## Cara mengerjakan

Kerjakan satu fase di [rencana.md](rencana.md) untuk submission awal. Fase itu sudah selesai. Submission akhir dikerjakan satu fase di [dev-2/](dev-2/README.md). Setelah satu fase selesai, berhenti dan jelaskan apa yang berubah. Jangan menulis seluruh aplikasi dalam satu giliran.

Pengguna ingin proses belajar tetap ada. Perubahan kode disertai alasan singkat yang bisa diikuti pemula.

## Status saat berkas ini dibuat

24 November 2026. Proyek Xcode sudah ada di root workspace. Isinya masih template hello. Tema, nama, API, dan arsitektur sudah dikunci di [keputusan.md](keputusan.md). Foto dan nama About memakai identitas yang sudah dikonfirmasi pada proyek Rak Gim.
