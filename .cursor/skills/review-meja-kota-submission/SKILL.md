---
name: review-meja-kota-submission
description: >-
  Reviews the Meja Kota Xcode project against the Dicoding iOS Expert
  submission criteria. Use when the user asks for a review, a submission check,
  a grade estimate, or a pre-zip check, including Indonesian requests such as
  cek submission, cek kriteria, nilai, or siap kirim.
---

# Review the Meja Kota submission

Read `plan/kriteria.md` and `plan/keputusan.md`. Compare them with the code in `MejaKota/`, not with the plan alone. Do not change code during the review unless the user asks for a fix.

## Check order

1. Home, detail, favorite, and about exist and connect.
2. The home list is dynamic. Each row has a name, an image, a city, and a rating.
3. Detail loads `/detail/{id}` and shows description, address, categories, foods, drinks, and reviews. The list passes only the id.
4. Favorites are stored with Realm and return through a publisher. The favorite screen is a list and opens detail.
5. About shows Chairul Amri and `profilePhoto`.
6. Network and database access start as `AnyPublisher` in the data sources. Alamofire and Realm stay in Data.
7. Domain models are separate from response and entity types. The repository maps between them.
8. Swinject registrations live in `AppContainer`. Views, presenters, and use cases do not construct their own dependencies.
9. Domain tests exist and do not import Alamofire or Realm.
10. The deployment target is iOS 18.0 and the project builds for the iPhone simulator.
11. The wireframe is lo-fi and matches the features that exist. For the zip, follow `package-meja-kota-submission`.

## Report format

Write the report in Indonesian:

```markdown
## Hasil
Belum siap kirim. / Siap kirim.

## Wajib
- [lulus atau kurang] criterion and the file that shows it

## Saran nilai
- missing items that matter for the code as it is now

## Risiko
- build, photo, architecture leak, or zip archive
```

After the report, fix only the items the user asks for.
