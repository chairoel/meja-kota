---
name: implement-meja-kota-submission
description: >-
  Implements the next incomplete phase of the Dicoding iOS Expert submission
  Meja Kota (SwiftUI, restaurant catalog, Clean Architecture, Combine,
  Swinject). Use when the user asks to continue, build, implement, or fix the
  app, including Indonesian requests such as lanjut, buat, kerjakan fase,
  halaman utama, detail, favorit, about, or wireframe.
---

# Implement the Meja Kota submission

## Steps

1. Read `plan/rencana.md`, `plan/keputusan.md`, and the matching file in `plan/dev/`.
2. Choose the first phase that is not done.
3. Implement only that phase, following `plan/dev/` and the project rules.
4. When the phase changes visible behavior, run it on the iPhone 16 simulator.
5. When the phase adds tests, run `MejaKotaTests`.
6. Stop. Explain what changed and which phase comes next.

Do not build the whole app in one turn. Do not create a zip unless the user asks and the current phase is 15.

## When blocked

- The about photo file is missing: stop and ask. Do not generate a face.
- The API fails: show the error state. Do not replace the data with a fake restaurant list.
- A phase would import Alamofire, Realm, or SwiftUI into Domain: stop and move that code to Data or Presentation.
- The iOS target or bundle id drifts from `plan/keputusan.md`: set them back to iOS 18.0 and `com.chairulamri.MejaKota`.

## After a phase

Mark the phase done in `plan/rencana.md`, `plan/dev/README.md`, and the phase file. Write the user-facing summary in Indonesian:

- Phase completed
- Files changed
- How to try it in the simulator
- Submission criteria this phase now meets
