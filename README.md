# Awesome Places

**flutter-ui-practice-04** — A Flutter travel UI practice app for discovering destinations by category, rating places, sending feedback, and booking a tour ride.

## Features

- **Home dashboard** with category shortcuts for Natural Wonders, Nightlife, Landmarks, and Cultural places.
- **Category detail pages** with reusable place cards, images, and descriptions.
- **Cultural page** with interactive 5-star rating, feedback input, and snackbar confirmation.
- **Book Tour page** with vehicle selection (Car, Bike, Bus), selected place rating, user details form, and team size counter.

## Screenshots

All screenshots are stored in the [`screenshots/`](screenshots/) folder.

| | | |
|:---:|:---:|:---:|
| <img src="screenshots/1.png" width="250" alt="Home Screen"/> | <img src="screenshots/2.png" width="250" alt="Natural Wonders"/> | <img src="screenshots/3.png" width="250" alt="Nightlife"/> |
| **Home** | **Natural Wonders** | **Nightlife** |
| <img src="screenshots/4.png" width="250" alt="Landmarks"/> | <img src="screenshots/5.png" width="250" alt="Cultural"/> | <img src="screenshots/6.png" width="250" alt="Book a Tour"/> |
| **Landmarks** | **Cultural (Rating & Feedback)** | **Book a Tour** |

## Reusable Components

Shared UI pieces live in `lib/widgets/` and shared category content in `lib/pages/place_category_page.dart`:

- `AppBackAppBar` — common back-button app bar with colored title and home fallback navigation.
- `StarRating` — interactive 5-star rating bar with customizable colors, size, and background.
- `AppTextField` — rounded outlined text field with optional label and hint text.
- `AppButton` — stadium-shaped pill button with configurable color, padding, and text style.
- `ReusableContainer1` — colored category/button container with built-in `onTap`.
- `ReusableCard2` — place card with title, image, description, and optional tap handling.
- `PlaceCategoryPage` — shared category page layout used by Natural Wonders, Nightlife, and Landmarks.

## Project Structure

```text
lib/
├── constants/          # AppColors, AppTextStyles, AppConstants
├── pages/              # HomePage, category pages, Cultural, BookTour
├── widgets/            # Reusable UI components
├── main.dart           # App entry point
screenshots/            # App screenshots shown in this README
assets/
├── fonts/              # Inter font family
└── places/             # Place, category, and vehicle images
```

## Getting Started

```bash
flutter pub get
flutter run
```

To run static analysis and tests:

```bash
flutter analyze
flutter test
```
