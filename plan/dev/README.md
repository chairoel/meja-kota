# Rencana pengembangan per fase

Langkah kerja untuk mengerjakan [rencana.md](../rencana.md). Keputusan produk tetap di [keputusan.md](../keputusan.md). Syarat lulus tetap di [kriteria.md](../kriteria.md). Kontrak data ada di [api-restaurant.md](../api-restaurant.md).

Satu berkas, satu fase. Kerjakan berkas yang paling awal yang belum selesai, lalu berhenti.

| Fase | Berkas | Hasil yang terlihat |
|---|---|---|
| 1 | [fase-1.md](fase-1.md) | Aplikasi hello terbuka di iPhone 16 |
| 2 | [fase-2.md](fase-2.md) | Lo-fi beranda, detail, favorit, dan about |
| 3 | [fase-3.md](fase-3.md) | Package terpasang, aplikasi masih hello |
| 4 | [fase-4.md](fase-4.md) | Model domain dan use case |
| 5 | [fase-5.md](fase-5.md) | Tes use case lulus |
| 6 | [fase-6.md](fase-6.md) | Nama restoran dari API |
| 7 | [fase-7.md](fase-7.md) | Daftar gambar, nama, kota, dan peringkat |
| 8 | [fase-8.md](fase-8.md) | Detail satu restoran dari id |
| 9 | [fase-9.md](fase-9.md) | Favorit tersimpan di Realm |
| 10 | [fase-10.md](fase-10.md) | Tiga tab dan keadaan favorit kosong |
| 11 | [fase-11.md](fase-11.md) | Tombol hati menambah dan menghapus |
| 12 | [fase-12.md](fase-12.md) | About dengan nama dan foto asli |
| 13 | [fase-13.md](fase-13.md) | Pencarian di Beranda |
| 14 | [fase-14.md](fase-14.md) | Layar rapi di potret |
| 15 | [fase-15.md](fase-15.md) | Arsip bila diminta |

## Sebelum mulai satu fase

1. Baca berkas fase itu sampai selesai.
2. Baca ulang [api-restaurant.md](../api-restaurant.md) bila fase itu menyentuh data.
3. Baca ulang [keputusan.md](../keputusan.md) bila fase itu menyentuh injection atau layer.
4. Jalankan di simulator iPhone 16 bila fase itu mengubah tampilan. Lihat [lingkungan.md](../lingkungan.md).

## Setelah satu fase

Centang fase di [rencana.md](../rencana.md) hanya setelah syarat "selesai bila" pada berkas fase itu terpenuhi. Tulis statusnya menjadi "selesai" plus satu kalimat bukti di berkas fase dan di tabel bawah. Jelaskan ke pengguna, dalam bahasa Indonesia:

- fase yang selesai
- berkas yang berubah
- cara mencoba di simulator
- butir kriteria yang baru terpenuhi

Fase berikutnya tidak dikerjakan pada giliran yang sama.

## Status pengerjaan

| Fase | Status |
|---|---|
| 1 | Selesai. Aplikasi hello terbuka di iPhone 16. |
| 2 | Selesai. Lima PNG lo-fi ada di Wireframe/. |
| 3 | Selesai. Package ter-resolve dan aplikasi hello tetap terbuka di iPhone 16. |
| 4 | Selesai. Model domain dan use case ada, target aplikasi tetap build. |
| 5 | Selesai. Enam tes use case lulus dengan repository palsu. |
| 6 | Selesai. Nama restoran dari API tampil, kegagalan menampilkan kalimat Indonesia. |
| 7 | Selesai. Daftar gambar, nama, kota, dan peringkat tampil di iPhone 16, termasuk keadaan memuat dan gagal. |
| 8 | Selesai. Baris Melting Pot membuka detail dari id, dengan deskripsi, alamat, kategori, menu, dan ulasan. |
| 9 | Selesai. Favorit bisa ditambah, dibaca, dan dihapus lewat Realm. Layar utama tetap daftar API. |
| 10 | Selesai. iPhone 16 menampilkan tiga tab. Tab Favorit kosong menampilkan "Belum ada restoran favorit." Beranda dan detail tetap berjalan. |
| 11 | Selesai. Hati pada Melting Pot menambah baris di tab Favorit, menekan lagi menghapusnya, dan baris favorit membuka detail. |
| 12 | Selesai. Tab Tentang menampilkan Chairul Amri dan foto dari asset profilePhoto. |
| 13 | Selesai. Kolom Cari restoran di Beranda mengganti daftar setelah jeda, kata kosong mengembalikan /list, dan kata yang tidak cocok menampilkan kalimat kosong. SearchInteractorTests tetap lulus. |
| 14 | Selesai. Layar potret di iPhone 16 memakai aksen terracotta pada tab dan navigasi, gambar punya placeholder, dan alur daftar, detail, favorit, cari, serta tentang tetap berjalan. MejaKotaTests lulus. |
| 15 | Selesai. `MejaKota-Submission.zip` terbuka menjadi satu folder `MejaKota/` dan salinannya berhasil di-build untuk iPhone 16. |
