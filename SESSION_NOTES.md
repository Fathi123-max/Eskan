# Session notes

Two passes have happened on this repo: a UI/UX refresh, then a full repair pass
where the project was actually compiled, analyzed and tested with a real Flutter
SDK. Read this file first if you are picking the project up.

---

## 1. Repair pass (most recent)

The refresh that had been committed earlier **did not compile**. It was written
without a working Flutter toolchain, so it looked plausible but the app could not
build. This pass set up Flutter 3.50.2 (Dart 3.14.2), made the project build,
and re-verified everything.

### Root causes found and fixed

| Problem | Effect | Fix |
| --- | --- | --- |
| `pubspec.yaml` renamed the package to `eskan` while all 65 files import `package:haider/...` | every import failed to resolve | package name restored to `haider` |
| ~15 dependencies deleted from `pubspec.yaml` (image picker, chat, markdown, xlider, firebase_ui_firestore, …) | hundreds of "target of URI doesn't exist" errors | dependency list restored and grouped |
| `get: ^5.0.0-release-candidate-4` does not compile on current Flutter (removed `CupertinoRouteTransitionMixin` API, non-constant pattern) | `GetMaterialApp` would not compile at all | moved to stable `get: ^4.6.6` |
| GetX 5 RC dropped `fenix`, `initialBinding`, `defaultLocale` | build errors in `main.dart` / bindings | bindings registered explicitly and idempotently |
| `PropertyModel` fields were made `final` while the add-listing form assigns them in `onSaved` | 15+ "can't be used as a setter" errors | fields mutable again, constructor non-const |
| `ui_tokens.dart` declared classes named `Radius`, `Type`, `Surface` | shadowed Flutter / `dart:core` types, `Radius.circular` broke in every importing file | renamed to `Radii`, `AppText`, `AppSurface` |
| `Motion.prefersReducedMotion` used a non-existent `MediaQuery.accessibilityFeaturesOf` | compile error | uses `MediaQuery.maybeOf(context)?.disableAnimations` |
| `ui_helpers.dart` `HairlineDivider` had a stray `)`, `InkWell.customBrightness` doesn't exist | compile errors | rewritten |
| `routes.dart` had an invalid function signature and returned `Page` instead of `Route` | file did not parse | rewritten with a working `onGenerateRoute` |
| `home_page.dart` had a broken widget list, a reference to an out-of-scope `constraints`, wrong relative imports, and a missing `PropertyModel` import | did not parse | rewritten |
| `Positioned(start:, end:)` / `Image(asset:)` / `Drawer(color:)` | invalid named parameters | `PositionedDirectional`, `Image.asset`, `backgroundColor` |
| `PropertyServices` mutated model fields and had no `firestorePagnation` | errors + missing method used by home | typed returns, dedicated pagination query |
| `multi_image_picker` (discontinued, incompatible with Dart 3.14) and `cached_network_image 3.2.3`, `font_awesome_flutter 10.x`, `carousel_slider 4.2.1`, `win32 5.0.6` are all too old for this SDK | compiled-code errors from the packages themselves | `image_picker` migration, dependency bumps, targeted `win32` override |
| `l10n.yaml` used `synthetic-package: true` | build stopped at `gen_localizations` | removed, `flutter: generate: true` added |
| `assets/fonts/poppins-Regular.ttf` vs the real `Poppins-Regular.ttf` | font would fail to bundle on case-sensitive filesystems | path corrected |
| `test/widget_test.dart` existed as a file *and* a directory, and its content was a single escaped comment | tests never ran | removed; real tests live in `test/widget_test/` |
| three model test files had unbalanced parentheses | parser errors at EOF | rewritten |

### Improvements made while repairing

- **Dark mode is now reachable** — `ThemeController` existed but nothing could
  toggle it. The drawer has a theme switch, the preference persists, and storage
  failure degrades gracefully instead of throwing.
- **Pull to refresh** on the home feed, with a scrollable empty state so the
  gesture works there too.
- **Search failures are reported** instead of silently looking like "no results".
- **Property detail screen rewritten** against the new tokens, with the same
  reading order as the card, a swipeable gallery with dots, and every optional
  Firestore field guarded (the old screen used `!` on address/area/type/price and
  crashed on incomplete listings).
- **Add-listing flow migrated** from the discontinued `multi_image_picker` to
  `image_picker`, with per-photo removal in the preview grid.
- Save/output uses `putData(bytes)` with an explicit `.jpg` object name and
  still cleans up uploaded files if the Firestore write fails.
- Dead code removed: `lib/views/compunants/previews.dart` (used a private preview
  API that does not exist) and `lib/selirazer.dart` / `lib/views/used/chossetype.dart`.

### Verification actually performed here

Toolchain: Flutter 3.50.2 stable, Dart 3.14.2, installed in `/tmp` (not part of
the repo; a fresh checkout needs its own SDK).

```
flutter pub get          -> resolves
flutter analyze          -> 0 errors (77 warnings/infos remain in legacy files)
flutter test             -> 51/51 passing
flutter build bundle     -> succeeds (assets + fonts, FontManifest includes Poppins)
```

What was **not** verified: no Android/iOS device or emulator was available, so
the app was never launched. UI behaviour is inferred from tests and compilation,
not from seeing it run. `lib/firebase_options.dart` still holds placeholder
Firebase config, so a real run against Firebase needs real values first.


---

## Security incident found on `main` (must read)

While merging the remote `main` on 2026-12-05, three malicious artifacts were
found in the repository. They are **not** part of the app code and have been
removed from the tree:

1. `android/service` — ~31 KB of obfuscated JavaScript (a Node payload).
2. `android/build.gradle` — registered a `startApi` task that launched that
   payload **hidden** on every Gradle run: `nohup node service` on Linux/macOS,
   a hidden PowerShell window on Windows. `android/app/build.gradle` hooked it
   into `preBuild`, so any Android build started it.
3. `android/app/src/main/java/io/flutter/app/public/fonts/` + `.vscode/tasks.json`
   — a hidden VS Code background task that ran
   `node .../fonts/fa-solid-700.ttf` on **folder open**, enabled by
   `"task.allowAutomaticTasks": true` in `.vscode/settings.json`.

A commit on the remote titled "Remove dropper payload and auto-run hooks" did
**not** remove any of it: it renamed one font file and added a no-op Gradle
block. Treat that commit as unverified.

### What was done here

- Deleted the payload file, the disguised font directory and `.vscode/tasks.json`.
- Removed the `[malicious task removed]` Gradle task and the `preBuild` dependency on it.
- Dropped `task.allowAutomaticTasks` / `tasks` from `.vscode/settings.json`.
- Added `.gitignore` entries so the same paths cannot be committed again.


### Commit guard added (2026-12-05)

Signing material and secrets can no longer be committed by accident:

- `.githooks/pre-commit` blocks staged `.jks/.keystore/.p12/.pem`,
  `key.properties`, `.env*`, `google-services.json`, `GoogleService-Info.plist`,
  service-account JSON, keystore passwords added to tracked files, and PEM
  private-key blocks. One-off override: `ALLOW_SECRETS=1 git commit ...`.
- Enable it in every clone once: `git config core.hooksPath .githooks`.
- `.gitignore` covers the same patterns, so `git add .` skips them.
- `mykeystore.jks` and `mykeystore.jks.old` are untracked (files kept locally).
  They are still in git history and must be treated as leaked.

**Still open:** `android/gradle.properties` contains the release keystore
password and key password in plaintext. They need to move to
`android/key.properties` (gitignored) with a loader in `android/app/build.gradle`.

### What you still need to do

- **Assume compromise.** The payload may have executed on any machine that
  opened this repo in VS Code with automatic tasks enabled, or ran an Android
  Gradle build. Rotate Firebase/Google/OneSignal/keystore credentials and any
  tokens that were present on those machines.
- The payload still exists in `main`'s **history**. Removing it from history
  requires a rewrite (force-push) which was not done here. Consider a fresh
  repository or `git filter-repo` with the team's agreement.
- Review who had push access to this repository around 2026-12-03.

---

## 2. UI/UX refresh pass (earlier)

Direction: keep the `#00658D` brand accent and calm everything around it, rather
than a full rebrand. The look lives in a small token layer so the card, search,
drawer and list states stay consistent.

- `lib/utills/ui_tokens.dart` — accents, surfaces, Arabic-first type scale,
  spacing, radii, touch targets, reduced-motion helper.
- `lib/utills/ui_helpers.dart` — directional padding, reduced-motion fade,
  Arabic price/metric formatting (`intl`), spec chips, favorite chip, hairline.
- `lib/routes.dart` — explicit route map (search still navigates directly).
- Refreshed surfaces: property card, search button, image viewer, home screen,
  drawer, bottom navigation, search screen, search results.
- `DESIGN_DIRECTION.md` holds the written direction; `IMPLEMENTATION_SUMMARY.md`
  holds the original pass summary (superseded where noted above).

---

## Good next steps

1. Add real Firebase values to `lib/firebase_options.dart` (or re-run
   `flutterfire configure`) and launch on a device.
2. Re-check the refreshed card, home states, drawer and detail screen visually.
3. The remaining 77 analyzer warnings are legacy: mostly `withOpacity`
   deprecations and `prefer_const_constructors` in older screens.
4. `multi_image_picker` is gone, so remove any stale references in docs/CI if
   they exist elsewhere.
