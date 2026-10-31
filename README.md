# Movie Review App

A Flutter app for discovering, rating and reviewing movies. It is built with
clean architecture, BLoC/Cubit, Firebase Auth and Cloud Firestore.

## Screens

Splash · Onboarding · Login & Register · Home (trending + popular) · Explore
(search, genre filter, sort) · Movie Details (poster, story, ratings, cast) ·
Reviews · Write a Review · Watchlist · Profile (user info + personal reviews)

## Firebase setup

1. Create a project in the [Firebase console](https://console.firebase.google.com/).
2. Enable **Authentication → Sign-in method → Email/Password**.
3. Create a **Cloud Firestore** database.
4. Install the CLIs and generate `lib/firebase_options.dart`, which replaces
   the placeholder that is checked in:

   ```bash
   npm install -g firebase-tools
   dart pub global activate flutterfire_cli
   firebase login
   flutterfire configure
   ```

5. Copy [`firestore.rules`](firestore.rules) into **Firestore → Rules** and
   publish them. You can also deploy them with `firebase deploy --only firestore:rules`.
6. Run `flutter run`.

The first signed-in launch seeds the `movies` collection with a starter
catalog from `lib/features/movies/data/seed/movie_seed_data.dart`.

## Firestore structure

| Path | Contents |
| --- | --- |
| `users/{uid}` | name, email, createdAt |
| `users/{uid}/watchlist/{movieId}` | snapshot of a saved movie |
| `movies/{movieId}` | movie data, cast, `reviewsCount`, `userRatingSum` |
| `reviews/{movieId}_{uid}` | one review per user per movie (1–5 stars) |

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

## Tests

```bash
flutter test
```
