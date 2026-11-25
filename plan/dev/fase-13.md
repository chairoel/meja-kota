# Fase 13 — Pencarian

Tujuan: menemukan restoran dari Beranda dengan Combine.

## Berkas

```text
MejaKota/Module/Home/Presenter/HomePresenter.swift
MejaKota/Module/Home/View/HomeView.swift
MejaKota/Core/DI/AppContainer.swift
```

`HomePresenter` menerima `HomeUseCase` dan `SearchUseCase` dari container.

## Alur

View memakai `.searchable` dengan prompt "Cari restoran". Tiap perubahan teks memanggil `presenter.updateQuery(_:)`.

Presenter memegang `PassthroughSubject<String, Never>`.

- `debounce` 400 ms
- `removeDuplicates`
- query kosong memanggil `HomeUseCase`
- query berisi kata memanggil `SearchUseCase`
- subscribe baru membatalkan subscribe daftar atau cari yang belum selesai
- hasil array kosong menjadi teks "Tidak ada restoran untuk kata itu."
- kegagalan jaringan tetap ".failed" dengan tombol "Coba Lagi"

Pemotongan spasi tetap di `SearchInteractor`, sesuai fase 4.

## Selesai bila

Di iPhone 16, mengetik kata yang cocok, misalnya "kafe", mengganti daftar setelah jeda singkat. Mengosongkan kolom mengembalikan daftar `/list`. Kata yang tidak cocok menampilkan kalimat kosong, bukan layar gagal. Tes `SearchInteractor` masih lulus.

## Belum dikerjakan

Poles warna dan arsip.

## Status pengerjaan

Selesai. Di iPhone 16 Pro, kata "kafe" mengganti daftar setelah jeda, kolom kosong mengembalikan daftar /list, dan "zzzzqqq" menampilkan "Tidak ada restoran untuk kata itu." Kolom yang sama sudah tampil di iPhone 16. SearchInteractorTests tetap lulus.
