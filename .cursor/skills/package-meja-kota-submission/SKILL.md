---
name: package-meja-kota-submission
description: >-
  Lists which Meja Kota files belong in the Dicoding submission zip and which
  must stay out. Use when the user wants to submit, archive, or zip the
  project, or asks which folders or files are unused, including Indonesian
  requests such as submit, kirim, arsip, zip, or file yang tidak ikut.
---

# Package the Meja Kota submission

Read the workspace root. That folder is the Xcode project. Do not create the zip until the user asks for the file and phase 15 is the active phase.

## Keep

These are the only items that go into the archive:

- `MejaKota.xcodeproj/` without `xcuserdata/`
- `MejaKota/` — Swift sources and `Assets.xcassets`
- `MejaKotaTests/`
- `Wireframe/`
- `.swiftlint.yml`

The zip contains one folder named `MejaKota`. Do not put a zip inside the zip.

```text
MejaKota/
  MejaKota.xcodeproj/
  MejaKota/
  MejaKotaTests/
  Wireframe/
  .swiftlint.yml
```

## Leave out

| Path | Why it stays out |
|---|---|
| `plan/` | Working notes, at the class workspace root |
| `.cursor/` | Agent rules and skills |
| `.git/` | Local history |
| `.DS_Store` | Finder metadata, at any depth |
| `xcuserdata/` | Personal Xcode state |
| `DerivedData/`, `build/` | Build products |

Also leave out a screenshot used as the lo-fi and any nested `.zip`.

## Report

Write the report in Indonesian:

```markdown
## Ikut dikirim
- path

## Tidak dipakai
- path — alasan singkat

## Belum ada
- item yang wajib untuk zip tetapi belum ada
```

## When the user asks for the zip

1. Show the report first.
2. Stop if `Wireframe/` is missing or the four screens are not in the app yet.
3. Copy only the keep list into a temporary folder named `MejaKota`.
4. Omit every path in the leave-out table while copying.
5. Create one zip of that folder at the class workspace root.
6. Run `unzip -l` and confirm `plan`, `.cursor`, `.git`, `.DS_Store`, and `xcuserdata` are absent.
