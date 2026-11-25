# Fase 12 — Halaman about

Tujuan: biodata langsung terlihat.

## Berkas

```text
MejaKota/Module/About/View/AboutView.swift
MejaKota/Assets.xcassets/profilePhoto.imageset/
```

## Foto

Salin berkas yang sudah dikonfirmasi:

`Belajar Fundamental Aplikasi iOS/RakGim/RakGim/Assets.xcassets/profilePhoto.imageset/profilePhoto.jpg`

ke imageset `profilePhoto` pada asset Meja Kota. Jangan membuat gambar wajah baru. Bila berkas itu tidak ada, berhenti dan minta foto kepada pengguna.

## AboutView

Ganti placeholder fase 10.

- `NavigationStack` dengan judul "Tentang"
- `Image("profilePhoto")`, lebar 240 pt, sudut 16 pt
- Teks "Chairul Amri"
- Jarak tepi 16 pt
- Tanpa form edit dan tanpa `UserDefaults`

Halaman tidak menunggu data jaringan.

## Selesai bila

Tab Tentang di iPhone 16 menampilkan nama Chairul Amri dan foto dari asset `profilePhoto`.

## Belum dikerjakan

Pencarian dan poles.

## Status pengerjaan

Selesai. Tab Tentang menampilkan judul Tentang, nama Chairul Amri, dan foto yang disalin dari asset profilePhoto Rak Gim.
