# Movie Review

<div align="center">
  <img src="assets/icons/app_icon.png" width="180" alt="Movie Review app icon">

  **Discover movies. Share opinions. Build your watchlist.**
</div>

## Visual Preview

| App icon |
| --- |
| ![Movie Review app icon](assets/icons/app_icon.png) |

## Features

- **Movie discovery** — Browse trending and popular movies.
- **Search and filtering** — Find movies by title or cast member and filter the catalog by genre.
- **Sorting** — Sort movie results by title, rating, release year or popularity.
- **Movie details** — View posters, storylines, release years, runtimes, genres, ratings and cast.
- **User reviews** — Submit, edit or delete a 1–5 star review with written feedback.
- **Review aggregates** — See the average rating and total number of reviews for each movie.
- **Personal watchlist** — Add or remove movies and view all saved titles in one place.
- **User profile** — View account details, personal review history, watchlist count and average rating.
- **Authentication** — Register, log in, reset passwords and log out with Firebase Authentication.
- **Dark mobile experience** — A consistent dark theme across onboarding, discovery and account screens.
- **Flavor environments** — Separate development, staging and production Firebase configurations.

## Screens

- Splash
- Onboarding
- Login and registration
- Home
- Explore
- Movie details
- Reviews
- Write or edit review
- Watchlist
- Profile

## Demo

> Add a recorded demo at `assets/demo.mp4` to show the app in action. The README can embed it with:
>
> ```html
> <video src="assets/demo.mp4" controls width="800"></video>
> ```

## Built With

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore
- flutter_bloc
- get_it
- cached_network_image
- Firebase App Distribution

## Run Locally

```bash
flutter pub get
flutter run --flavor dev
```

Firebase must be configured for the selected flavor. See [`firebase.json`](firebase.json),
[`firestore.rules`](firestore.rules) and the flavor files in [`lib/core/config/flavor.dart`](lib/core/config/flavor.dart).

## Test

```bash
flutter test
```
