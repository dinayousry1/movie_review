# Movie Review App

A Flutter app for discovering, rating and reviewing movies. It is built with
clean architecture, BLoC/Cubit, Firebase Auth and Cloud Firestore.

## Screens

Splash · Onboarding · Login & Register · Home (trending + popular) · Explore
(search, genre filter, sort) · Movie Details (poster, story, ratings, cast) ·
Reviews · Write a Review · Watchlist · Profile (user info + personal reviews)

## Flavors

| Flavor | Android package | App name | Run |
| --- | --- | --- | --- |
| dev | `com.example.abc.dev` | Movie Review Dev | `flutter run --flavor dev` |
| staging | `com.example.abc.staging` | Movie Review Staging | `flutter run --flavor staging` |
| prod | `com.example.abc` | Movie Review | `flutter run --flavor prod` |

All flavors share `lib/main.dart`. The flavor is read from `appFlavor` in
[`lib/core/config/flavor.dart`](lib/core/config/flavor.dart), which picks the
matching `lib/firebase_options_<flavor>.dart`. Dev and staging builds show a
corner banner. In VS Code, choose the flavor from the Run and Debug menu
(`.vscode/launch.json`).

### Firebase per flavor

All three flavors are registered as separate Android apps in the same Firebase
project (`abcd-adc2c`), each with its own app ID:

- **Authentication** is shared: one account can sign in to every flavor.
- **Firestore data** is separate: each flavor reads and writes only under
  `environments/{flavor}/` (see [Firestore structure](#firestore-structure)).
  Signing in to a flavor for the first time creates that flavor's profile.

| Flavor | Android config | Dart options |
| --- | --- | --- |
| dev | `android/app/src/dev/google-services.json` | `lib/firebase_options_dev.dart` |
| staging | `android/app/src/staging/google-services.json` | `lib/firebase_options_staging.dart` |
| prod | `android/app/src/prod/google-services.json` | `lib/firebase_options_prod.dart` |

A flavor whose `google-services.json` is missing fails to build. To
regenerate a flavor's Dart options:

```bash
flutterfire configure --project=abcd-adc2c \
  --out=lib/firebase_options_dev.dart \
  --android-package-name=com.example.abc.dev --platforms=android
```

iOS flavors also need Xcode schemes and iOS apps in Firebase, which aren't
set up yet; iOS builds fall back to prod.

## App icon

The source artwork is in `assets/icons/`. After changing it, regenerate the
icons for every platform with `dart run flutter_launcher_icons`
(configuration: [`flutter_launcher_icons.yaml`](flutter_launcher_icons.yaml)).

## Firebase setup

1. Create a project in the [Firebase console](https://console.firebase.google.com/).
2. Enable **Authentication → Sign-in method → Email/Password**.
3. Create a **Cloud Firestore** database.
4. Install the CLIs, then register each flavor as described under
   [Flavors](#flavors):

   ```bash
   npm install -g firebase-tools
   dart pub global activate flutterfire_cli
   firebase login
   ```

5. Deploy the Firestore rules. They apply to every flavor, since all
   flavors share the project:

   ```bash
   firebase deploy --only firestore:rules
   ```

   (`firebase.json` and `.firebaserc` already point at `abcd-adc2c`.) You can
   also paste [`firestore.rules`](firestore.rules) into **Firestore → Rules**.
6. Run `flutter run --flavor prod`.

The first signed-in launch of each flavor seeds its `movies` collection with
a starter catalog from `lib/features/movies/data/seed/movie_seed_data.dart`.

## Firestore structure

Every path below lives under `environments/{flavor}/` (`dev`, `staging` or
`prod`); [`FlavorFirestore`](lib/core/firebase/flavor_firestore.dart) adds
the prefix, and the security rules deny anything outside it.

| Path | Contents |
| --- | --- |
| `users/{uid}` | name, email, createdAt, lastLoginAt |
| `users/{uid}/watchlist/{movieId}` | snapshot of a saved movie |
| `movies/{movieId}` | movie data, cast, `reviewsCount`, `userRatingSum` |
| `reviews/{movieId}_{uid}` | one review per user per movie (1–5 stars) |

Each flavor seeds its own movie catalog on its first signed-in launch.

A transaction keeps the review aggregates on each movie in sync whenever a
review is created, edited or deleted.

## Architecture

```
lib/
  core/            theme, DI (get_it), routing, errors, Result type, shared widgets
  features/
    <feature>/
      domain/        entities, repository contracts, use cases (pure Dart)
      data/          Firebase data sources, models, repository implementations
      presentation/  cubits, pages, widgets
```

Features: `splash`, `onboarding`, `auth`, `movies` (home, explore, details),
`reviews`, `watchlist`, `profile`, `main` (bottom navigation shell).

## CI/CD: Firebase App Distribution

[`.github/workflows/android-distribution.yml`](.github/workflows/android-distribution.yml)
runs on every push to these branches (or manually from the Actions tab):

| Branch | Flavor | GitHub environment |
| --- | --- | --- |
| `dev` | dev | `dev` |
| `staging` | staging | `staging` |
| `main` | prod | `production` |

It analyzes and tests the code, builds a signed arm64 release APK of the
flavor, keeps it as a workflow artifact for 14 days, and uploads it to
Firebase App Distribution with the commit message as release notes. The
GitHub run number becomes the Android build number.

### One-time setup

1. **Upload keystore.** Create it once and keep it safe; every build must be
   signed with the same key so testers can update.

   ```powershell
   keytool -genkeypair -v -keystore upload-keystore.jks -storetype JKS `
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("upload-keystore.jks")) | Set-Clipboard
   ```

2. **Service account.** In Google Cloud Console → IAM → Service accounts
   (project `abcd-adc2c`), create one with the **Firebase App Distribution
   Admin** role and download a JSON key.

3. **GitHub secrets** (Settings → Secrets and variables → Actions):

   | Secret | Value |
   | --- | --- |
   | `ANDROID_KEYSTORE_BASE64` | base64 of `upload-keystore.jks` (step 1) |
   | `ANDROID_KEYSTORE_PASSWORD` | keystore password |
   | `ANDROID_KEY_ALIAS` | key alias, e.g. `upload` |
   | `ANDROID_KEY_PASSWORD` | key password |
   | `FIREBASE_SERVICE_ACCOUNT_JSON` | full contents of the service account JSON |

4. **Testers.** Set these GitHub variables (per environment, so each flavor
   can go to different people):

   | Variable | Value |
   | --- | --- |
   | `FIREBASE_TESTER_GROUPS` | comma-separated group **aliases** from Firebase → App Distribution → Testers & Groups (the group must already exist) |
   | `FIREBASE_TESTERS` | comma-separated tester emails |

   With neither set, the release is uploaded but not sent to anyone.

5. **Optional:** in Settings → Environments → `production`, add required
   reviewers so prod builds wait for approval before distributing.

Locally, release builds read `android/key.properties` if it exists and
otherwise fall back to the debug key. Both `key.properties` and keystores are
git-ignored.

## Tests

```bash
flutter test
```
