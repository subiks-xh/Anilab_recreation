# AniLab - Free Anime Streaming Application

AniLab is a modern Flutter application for streaming anime content with a beautiful dark theme UI design.

## Features

- **Auto-scrolling Featured Carousel**: Showcases popular anime with automatic horizontal scrolling
- **Multiple Anime Sections**: Top Airing, New Episode Releases, and Continue Watching
- **Dark Theme UI**: Modern, sleek design optimized for anime viewing
- **Bottom Navigation**: Easy navigation between Home, Schedule, My List, and Profile
- **Smooth Scrolling**: Auto-scrolling for featured content, manual scrolling for other sections
- **Responsive Design**: Works on Android, iOS, and Web platforms

## Project Structure

```
lib/
├── main.dart                    # Main app entry point
├── data/
│   └── anime_data.dart         # Static anime data
├── models/
│   └── anime.dart              # Anime model class
├── screens/
│   ├── home_screen.dart        # Main home screen
│   ├── schedule_screen.dart    # Schedule screen
│   ├── my_list_screen.dart     # My List screen
│   └── profile_screen.dart     # Profile screen
├── theme/
│   └── app_theme.dart          # App theme configuration
└── widgets/
    ├── anime_card.dart         # Reusable anime card widget
    ├── anime_section.dart      # Horizontal anime sections
    ├── continue_watching_section.dart  # Continue watching widget
    └── featured_carousel.dart  # Auto-scrolling carousel
```

## Getting Started

### Prerequisites

- Flutter SDK (^3.8.1)
- Dart SDK
- Android Studio / VS Code
- Android/iOS Emulator or Physical Device

### Installation

1. Clone the repository or navigate to the project directory
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

### Available Commands

- `flutter run` - Run the app in debug mode
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build iOS app
- `flutter build web` - Build web version
- `flutter test` - Run unit tests
- `flutter analyze` - Analyze code for issues

## Development Notes

- The app uses placeholder images in the `assets/images/` directory
- All anime data is currently static (located in `lib/data/anime_data.dart`)
- The featured carousel auto-scrolls every 5 seconds
- Bottom navigation supports 4 main sections

## Design Features

- **Auto-scrolling Carousel**: The featured anime section automatically scrolls horizontally
- **Manual Scrolling**: Other anime sections scroll only when dragged by the user
- **Dark Theme**: Consistent dark theme throughout the app
- **Rating Badges**: Color-coded rating badges (HD, PG, PG-13, G, R)
- **Continue Watching**: Shows progress bars for ongoing anime

## Future Enhancements

- Integration with anime APIs for real data
- User authentication and profiles
- Video player integration
- Download functionality
- Search and filters
- Favorites and watchlist management

---

Built with Flutter 💙
