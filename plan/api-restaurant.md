# API restoran

Bentuk ini mengikuti Restaurant API Dicoding. Aplikasi hanya men-decode field di tabel bawah. Field lain di respons diabaikan Codable.

Dicek 23 November 2026 dari laptop ini. Daftar, detail Melting Pot, dan pencarian `kafe` mengembalikan HTTP 200.

Tidak ada API key.

## Daftar

`GET https://restaurant-api.dicoding.dev/list`

```json
{
  "error": false,
  "message": "success",
  "count": 20,
  "restaurants": [
    {
      "id": "rqdv5juczeskfw1e867",
      "name": "Melting Pot",
      "description": "Lorem ipsum dolor sit amet...",
      "pictureId": "14",
      "city": "Medan",
      "rating": 4.2
    }
  ]
}
```

`count` adalah jumlah restoran pada respons ini. Yang ditampilkan adalah isi `restaurants`.

`id` bertipe String, misalnya `rqdv5juczeskfw1e867`. Jangan men-decode sebagai `Int`.

## Pencarian

`GET https://restaurant-api.dicoding.dev/search?q={kata}`

Bentuk elemen `restaurants` sama dengan daftar. Pembungkusnya memakai `founded`, bukan `count`.

```json
{
  "error": false,
  "founded": 4,
  "restaurants": []
}
```

Hasil kosong adalah keadaan sah: `founded` bernilai 0 dan `restaurants` berupa array kosong. Itu keadaan kosong, bukan error.

## Detail

`GET https://restaurant-api.dicoding.dev/detail/{id}`

Responsnya satu objek di dalam `restaurant`, bukan array.

```json
{
  "error": false,
  "message": "success",
  "restaurant": {
    "id": "rqdv5juczeskfw1e867",
    "name": "Melting Pot",
    "description": "Lorem ipsum dolor sit amet...",
    "city": "Medan",
    "address": "Jln. Pandeglang no 19",
    "pictureId": "14",
    "categories": [{ "name": "Italia" }, { "name": "Modern" }],
    "menus": {
      "foods": [{ "name": "Paket rosemary" }],
      "drinks": [{ "name": "Es krim" }]
    },
    "rating": 4.2,
    "customerReviews": [
      {
        "name": "Ahmad",
        "review": "Tidak rekomendasi untuk pelajar!",
        "date": "13 November 2019"
      }
    ]
  }
}
```

Teks `description` pada server ini sering berupa lorem ipsum. Tampilkan apa adanya. Jangan menggantinya dengan deskripsi karangan. Jangan memakai parser HTML.

`date` pada ulasan sudah berupa kalimat tanggal. Tampilkan apa adanya.

## Field Swift

Decoder tidak memakai `convertFromSnakeCase`. JSON ini sudah camel case.

| Properti Swift | Tipe | JSON | Lapisan |
|---|---|---|---|
| `id` | `String` | `id` | response, wajib |
| `name` | `String?` | `name` | response |
| `description` | `String?` | `description` | response |
| `pictureId` | `String?` | `pictureId` | response |
| `city` | `String?` | `city` | response |
| `rating` | `Double?` | `rating` | response |
| `address` | `String?` | `address` | response detail |
| `categories` | `[CategoryResponse]?` | `categories` | response detail |
| `menus` | `MenusResponse?` | `menus` | response detail |
| `customerReviews` | `[ReviewResponse]?` | `customerReviews` | response detail |

`CategoryResponse` dan elemen menu hanya punya `name: String?`. `ReviewResponse` punya `name`, `review`, dan `date`, semuanya `String?`.

Halaman daftar yang dicek tidak mengandung null. Field selain `id` tetap optional, karena kelas menolak model yang jatuh saat suatu field bernilai null.

`error == true` pada HTTP 200 adalah kegagalan. HTTP di luar 2xx, JSON rusak, dan kegagalan jaringan juga kegagalan. Jangan menampilkan daftar palsu sebagai pengganti.

## Gambar

`pictureId` bukan URL. Mapper yang merakit URL.

- Daftar dan favorit: `https://restaurant-api.dicoding.dev/images/medium/{pictureId}`
- Detail: `https://restaurant-api.dicoding.dev/images/large/{pictureId}`

View menerima `URL?` pada model domain. View tidak menempel host.

## Di domain

Mapper menghasilkan model ini. Nama kosong atau null menjadi `"Tanpa nama"` di mapper, supaya baris selalu punya judul.

```swift
struct Restaurant: Equatable, Identifiable {
    let id: String
    let name: String
    let city: String?
    let rating: Double?
    let imageURL: URL?
}

struct RestaurantDetail: Equatable, Identifiable {
    let id: String
    let name: String
    let city: String?
    let address: String?
    let rating: Double?
    let imageURL: URL?
    let description: String?
    let categories: [String]
    let foods: [String]
    let drinks: [String]
    let reviews: [RestaurantReview]
}

struct RestaurantReview: Equatable, Identifiable {
    let id: String
    let name: String
    let review: String
    let date: String
}
```

`RestaurantReview.id` dirakit mapper dari indeks dan isi ulasan. JSON ulasan tidak punya id.

Dari daftar, yang dikirim ke detail hanya `id`. Deskripsi di endpoint daftar tidak dipakai sebagai isi halaman detail.
