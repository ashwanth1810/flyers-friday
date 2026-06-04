# FlyersFriday

A local marketplace flyer discovery app built with Flutter. Lets users browse product flyers near them, view flyer details, and create new postings.

---

## Flutter Version

Built and tested with **Flutter 3.22.x (Dart 3.3.x)**

---

## Packages Used

| Package | Version | Purpose |
|---|---|---|
| `google_fonts` | ^6.2.1 | Sora + DM Sans typography |
| `cached_network_image` | ^3.3.1 | Efficient image loading |
| `flutter_staggered_grid_view` | ^0.7.0 | Grid layout |
| `intl` | ^0.19.0 | Number/date formatting |

---

## Folder Structure

```
lib/
├── main.dart                    # App entry point
├── screens/
│   ├── feed_screen.dart         # Home feed with search and categories
│   ├── flyer_details_screen.dart # Product detail page
│   └── create_post_screen.dart  # Create new flyer posting
├── widgets/
│   ├── flyer_card.dart          # Reusable product card
│   ├── category_chip.dart       # Horizontal category filter chips
│   └── custom_bottom_nav.dart   # Bottom navigation bar
├── models/
│   └── flyer_model.dart         # FlyerModel data class
├── data/
│   └── dummy_data.dart          # Static sample data
└── utils/
    └── app_theme.dart           # Colors, typography, theme config
```

---

## Setup Instructions

1. Make sure Flutter is installed: https://docs.flutter.dev/get-started/install

2. Clone or download the project folder.

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run on a connected device or emulator:
   ```bash
   flutter run
   ```

5. To build an APK:
   ```bash
   flutter build apk --release
   ```

> **Note**: The app uses network images from Unsplash. Make sure the device/emulator has internet access.

---

## Color Palette

| Name | Hex |
|---|---|
| Primary (Deep Indigo) | `#4F46E5` |
| Secondary (Orange) | `#F97316` |
| Background | `#F8FAFC` |
| Text Dark | `#1E293B` |
| Text Muted | `#94A3B8` |

---

## Features Completed

- **Screen 1 – Feed**
  - App bar with logo
  - Search bar with clear button
  - Featured banner with gradient
  - Horizontal category filter (All, Electronics, Watches, Bikes, Fashion, Home)
  - 2-column product grid with cards
  - Category + search filtering combined
  - Pull-to-refresh
  - FAB to open Create Posting

- **Screen 2 – Flyer Details**
  - Collapsible hero image with page indicator
  - Store info with Follow toggle
  - View count + Share/Save actions
  - Full product description
  - Validity dates, offer type, price, location metadata
  - Get Directions + Call CTA buttons

- **Screen 3 – Create Posting**
  - Step progress indicator
  - Image upload placeholder with toggle feedback
  - Title + description text fields
  - Custom-drawn map placeholder for target region
  - Frequency selector (Daily / Weekly / Monthly)
  - Preview & Post dialog flow

---

## Future Improvements

- Integrate Google Maps SDK for real map display
- Add Firebase backend for real flyer CRUD
- User authentication with Firebase Auth
- Real image upload via Firebase Storage or image_picker
- Push notifications for deals via FCM
- Animated shimmer loading skeletons
- Dark mode support
- Deep linking for sharing individual flyer pages
- Location services with geolocator package
