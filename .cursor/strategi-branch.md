# Strategi commit dan push Meja Kota

Contoh urutan commit dan push. Aturan yang dipakai ada di `.cursor/rules/branch-commits.mdc`. Berkas ini tetap di `dev` dan tidak disalin ke `main`.

Remote aplikasi: `https://github.com/chairoel/meja-kota.git`.

Dua branch punya tugas berbeda. `dev` menyimpan seluruh kerja. `main` menyimpan cuplikan yang boleh dilihat reviewer dan yang menjadi dasar unggahan. Keduanya tidak digabung dengan merge.

## Isi tiap branch

### `dev`

Semua yang ada di `main`, ditambah:

- `plan/` — keputusan, kriteria, catatan materi, `plan/dev/`, dan `plan/dev-2/`
- `.cursor/` — aturan dan skill untuk agen
- `context-menjadi-ios-developer-expert.md`

Kerja harian dilakukan di branch ini. Setelah selesai menyalin ke `main`, kembali ke `dev` sebelum mengedit apa pun. Checkout `main` menghilangkan `plan/` dan `.cursor/` dari working tree karena berkas itu tidak ada di `main`.

### `main`

Hanya jalur ini, di akar repositori:

```text
.github/workflows/build.yml
.swiftlint.yml
README.md
MejaKota.xcodeproj/
MejaKota/
MejaKotaTests/
Packages/Common/
Packages/Home/
Packages/Detail/
Packages/Favorite/
Wireframe/
```

`Packages/Core` tidak ada. Core diambil dari `https://github.com/chairoel/meja-kota-core` tag `1.0.0`.

`README.md` tetap di `main` meskipun tidak masuk zip. Badge CI dibaca GitHub dari berkas itu. Zip fase 11 tidak menyertakan `README.md`, `plan/`, atau `.cursor/`.

Yang tidak pernah di-commit di kedua branch:

- `.DS_Store`
- `xcuserdata/`
- `DerivedData/` dan `build/`
- token, credential, atau isi `git credential`
- zip submission
- folder `Pods`

## Dua jenis perubahan

| Perubahan | Commit di `dev` | Masuk `main` | Push |
|---|---|---|---|
| Kode, package, tes, wireframe, workflow, SwiftLint, `README.md` | Ya | Ya, jalur proyek saja | `main`, lalu `dev` |
| Status fase, `plan/`, `.cursor/`, catatan konteks | Ya | Tidak | `dev` saja |
| Keduanya dalam satu giliran | Dua commit: proyek dulu, catatan setelah CI lulus | Hanya commit proyek | `main` untuk proyek; `dev` untuk keduanya |

Catatan fase ditulis setelah run CI `main` lulus, supaya tautan run yang dicatat adalah run yang benar.

## Pesan commit

Pakai conventional commit, satu kalimat, bahasa Indonesia, fokus pada alasan:

```text
feat: ambil modul Core dari tag GitHub 1.0.0
ci: jalankan tes dan SwiftLint di GitHub Actions
docs: catat Core dari GitHub lulus di CI
chore: sisakan berkas proyek pada branch utama
```

Commit proyek di `dev` dan commit salinan di `main` boleh memakai pesan yang sama. Hash-nya tetap berbeda karena induk commit-nya berbeda. Jangan mengubah pesan lewat amend setelah push.

## Kerja di `dev`

1. Pastikan branch aktif `dev`.

```bash
git branch --show-current
git status -sb
```

2. Kerjakan perubahan. Jangan mengedit sambil berada di `main`.
3. Lihat yang akan masuk commit.

```bash
git status --short
git diff
git log -8 --oneline
```

4. Stage hanya berkas yang memang bagian commit itu.

Commit proyek:

```bash
git add .github .swiftlint.yml README.md \
  MejaKota.xcodeproj MejaKota MejaKotaTests Packages Wireframe
```

Commit catatan:

```bash
git add plan/dev-2/fase-N.md plan/dev-2/README.md plan/dev-2/progress.md
```

Jangan memakai `git add -A` atau `git add .` bila working tree juga memuat berkas yang belum waktunya di-commit.

5. Commit.

```bash
git commit -m "$(cat <<'EOF'
feat: kalimat alasan perubahan.

EOF
)"
```

6. `git status -sb` harus bersih, atau hanya menyisakan berkas yang sengaja ditunda.

Penghapusan berkas proyek di `dev` harus ikut commit, misalnya `git rm -r Packages/Core`. Menghapus folder di disk tanpa `git rm` membuat `main` tetap menyimpan salinan lama.

## Menyalin ke `main`

Lakukan ini hanya bila commit proyek di `dev` sudah ada dan working tree bersih.

### 1. Pindah ke `main`

```bash
git checkout main
git status -sb
```

`main` harus sejajar dengan `origin/main` sebelum salinan baru ditambahkan. Bila belum, push atau tarik dulu. Jangan menumpuk salinan di atas commit lokal yang belum di-push tanpa memeriksanya.

### 2. Ambil hanya jalur proyek dari `dev`

```bash
git checkout dev -- \
  .github \
  .swiftlint.yml \
  README.md \
  MejaKota.xcodeproj \
  MejaKota \
  MejaKotaTests \
  Packages \
  Wireframe
```

Perintah itu menyalin berkas yang ada di `dev`. Perintah itu tidak menghapus berkas yang sudah tidak ada di `dev`.

Contoh: `Packages/Core` dihapus di `dev`, tetapi `git checkout dev -- Packages` membiarkan `Packages/Core` tetap ada di index `main`. Hapus eksplisit:

```bash
git rm -r --ignore-unmatch Packages/Core
```

`--ignore-unmatch` membuat perintah tetap aman bila folder itu sudah tidak terlacak.

Ulangi pola yang sama untuk penghapusan lain. Setelah menyalin, bandingkan daftar berkas terlacak:

```bash
git ls-files Packages/Core
git diff --cached --stat
```

`git ls-files Packages/Core` harus kosong. Diff yang di-stage hanya boleh menyentuh jalur proyek. Bila muncul `plan/`, `.cursor/`, atau `context-menjadi-ios-developer-expert.md`, batalkan stage berkas itu dan jangan di-commit.

### 3. Commit di `main`

```bash
git commit -m "$(cat <<'EOF'
feat: kalimat yang sama dengan commit proyek di dev.

EOF
)"
```

### 4. Kembali ke `dev` sebelum melakukan hal lain

```bash
git checkout dev
git status -sb
```

Working tree harus menampilkan `plan/` dan `.cursor/` lagi. Jangan menulis status fase selagi branch aktif masih `main`. Berkas yang dibuat saat berada di `main` bisa menjadi untracked dan ikut ter-stage pada commit berikutnya.

## Push

Urutan saat ada commit proyek baru:

```bash
git push origin main
git push origin dev
```

Push `main` memicu workflow `.github/workflows/build.yml`, karena pemicunya `push` ke `main` dan setiap `pull_request`. Push `dev` tidak menjalankan workflow itu.

Tunggu run untuk commit `main` yang baru selesai. Yang harus lulus: resolve package, build, test `MejaKotaTests`, unggah artifact, dan SwiftLint. Baru setelah itu tulis status di `plan/dev-2/` dan push commit catatan ke `dev`.

```bash
git push origin dev
```

Jangan push `dev` ke `main`:

```bash
git push origin dev:main
```

Perintah itu mengganti isi `main` dengan seluruh `dev`, termasuk catatan studi.

Jangan `git push --force` dan jangan `git push --force-with-lease` ke `main` atau `dev`. Riwayat yang sudah di remote dibiarkan. Perbaikan dilakukan dengan commit baru.

Bila push `main` ditolak karena branch di remote lebih baru, jangan dipaksa. Lihat commit remote, lalu putuskan commit mana yang harus dipertahankan. `main` publik adalah yang dibaca reviewer.

## Cek setelah kedua branch ter-push

```bash
git fetch origin
git rev-parse dev origin/dev main origin/main
git diff --name-status main dev
```

Hasil `git diff --name-status main dev` hanya boleh penambahan catatan: `plan/`, `.cursor/`, dan `context-menjadi-ios-developer-expert.md`. Bila ada berkas proyek di daftar itu, ujung kedua branch belum sama dan salinan perlu diulang.

Daftar akar `main`:

```bash
git ls-tree --name-only main
```

Yang diharapkan:

```text
.github
.swiftlint.yml
MejaKota.xcodeproj
MejaKota
MejaKotaTests
Packages
README.md
Wireframe
```

## Urutan satu giliran yang mengubah kode

1. Di `dev`, ubah proyek dan jalankan tes atau simulator yang diminta fase itu.
2. Commit jalur proyek di `dev`.
3. Checkout `main`, salin jalur proyek dari `dev`, `git rm` untuk yang dihapus, commit.
4. Checkout `dev`.
5. Push `main`, lalu push `dev`.
6. Tunggu run Actions untuk hash `main` yang baru.
7. Bila lulus, tulis status di `plan/dev-2/fase-N.md`, `plan/dev-2/README.md`, dan `plan/dev-2/progress.md`.
8. Commit catatan di `dev`, push `dev` saja.
9. Bila CI gagal, perbaiki kode di `dev`, ulangi dari langkah 2. Jangan mematikan aturan SwiftLint dan jangan menghapus tes agar run menjadi hijau.

## Urutan bila hanya catatan yang berubah

1. Tetap di `dev`.
2. Commit berkas `plan/` atau `.cursor/` yang berubah.
3. `git push origin dev`.
4. Jangan checkout `main` dan jangan push `main`. Tidak ada run CI baru, dan itu sesuai karena proyek tidak berubah.

## Contoh yang sudah dijalankan

Perubahan proyek: Home, Detail, Favorite, dan target aplikasi memakai `https://github.com/chairoel/meja-kota-core` dari `1.0.0`. Folder `Packages/Core` dihapus.

1. Commit proyek di `dev`: `d1ab7bc` — `feat: ambil modul Core dari tag GitHub 1.0.0`.
2. Di `main`, jalur proyek disalin dari `dev`. `git checkout dev -- Packages` tidak menghapus Core, jadi `git rm -r Packages/Core` dijalankan sebelum commit.
3. Commit di `main`: `2020fb3`, pesan yang sama.
4. Kembali ke `dev`. Push `main`, lalu push `dev`.
5. Run https://github.com/chairoel/meja-kota/actions/runs/46410683327 untuk `2020fb3` lulus, termasuk tes dan SwiftLint.
6. Status fase ditulis di `dev` dan di-commit sebagai `f07d43c` — `docs: catat Core dari GitHub lulus di CI`. Commit itu tidak disalin ke `main`.

## Repositori Core bukan branch ketiga

`meja-kota-core` adalah git repository lain, bukan branch dari `meja-kota`.

- URL: `https://github.com/chairoel/meja-kota-core`
- Branch yang di-push: `main` repository itu
- Tag `1.0.0` menunjuk commit yang sama dengan isi package
- Aplikasi tidak mengunci dependency ke branch `master` atau `main`. Aturannya `upToNextMajorVersion` mulai `1.0.0`
- `Package.resolved` di aplikasi mengunci versi yang sudah ter-resolve. Mengubah isi Core tanpa tag baru tidak mengubah aplikasi sampai versi di-resolve ulang
- Jangan menyalin folder Core kembali ke `Packages/Core` di `meja-kota`

Perubahan domain berikutnya dibuat di repository Core, diberi tag baru, lalu aplikasi di-resolve ulang. Commit aplikasi yang berubah karena resolve itu mengikuti strategi `dev` lalu salin ke `main` di atas.

## Yang tidak dilakukan

- `git merge dev` saat berada di `main`
- `git merge main` hanya untuk merapikan `dev`, bila itu akan menarik commit salinan dan mengacak riwayat catatan
- `git checkout dev -- .` dari `main`, karena titik menyalin catatan studi juga
- Menganggap `git checkout dev -- <folder>` ikut menghapus berkas yang sudah dihapus di `dev`
- Mengedit `plan/` atau `.cursor/` saat branch aktif adalah `main`
- Menulis status fase sebelum run CI `main` lulus
- Force-push
- Mengubah `git config`
- Commit kosong
- Memasukkan `plan/`, `.cursor/`, atau catatan konteks ke `main`
- Membuat zip pada saat yang sama dengan commit, kecuali fase arsip memang diminta

`dev` tidak perlu di-merge ke `main` agar tetap ikut proyek. Isi proyek disamakan dengan menyalin jalur. Isi catatan tetap hanya di `dev`.
