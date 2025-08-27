# MEDHUB.TJ - Centralized Medical Directory for Tajikistan

A modern, fast, and beautiful Flutter mobile app for citizens to find verified medical institutions, view doctor profiles, and request appointments across Tajikistan.

## 🏥 Features

- **Find Medical Institutions**: Search hospitals, clinics, and laboratories
- **Doctor Profiles**: View detailed information about medical professionals
- **Interactive Map**: Browse medical facilities on an interactive map
- **Appointment Requests**: Submit and track appointment requests
- **Multi-language Support**: Tajik, Russian, and English
- **Offline Support**: Cache data for offline access
- **Favorites**: Save institutions and doctors for quick access
- **Top Rated**: Discover the best medical facilities and doctors

## 🛠 Tech Stack

- **Framework**: Flutter 3.22+
- **Language**: Dart 3
- **Architecture**: Clean Architecture with feature-first folders
- **State Management**: Riverpod (hooks_riverpod)
- **Navigation**: go_router
- **Networking**: dio + retrofit
- **Local Storage**: hive
- **Maps**: flutter_map (OpenStreetMap)
- **Internationalization**: easy_localization
- **UI**: Material 3 with dynamic colors

## 📱 Screenshots

*Screenshots will be added here*

## 🚀 Getting Started

### Prerequisites

- Flutter 3.22+ installed
- Dart 3+
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-org/medhub_tj.git
   cd medhub_tj
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up environment**
   ```bash
   cp .env.sample .env
   # Edit .env with your configuration
   ```

4. **Generate code**
   ```bash
   make gen
   # or
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

5. **Run the app**
   ```bash
   make run
   # or
   flutter run
   ```

### Development Commands

```bash
# Generate code (freezed, json_serializable, etc.)
make gen

# Run the app
make run

# Run tests
make test

# Clean build artifacts
make clean

# Format code
make format

# Run static analysis
make analyze

# Watch for changes and regenerate code
make watch
```

## 📁 Project Structure

```
lib/
├── app/
│   ├── app.dart                 # Main app configuration
│   ├── router.dart              # Navigation configuration
│   ├── theme/
│   │   ├── theme.dart           # Material 3 theme
│   │   ├── typography.dart      # Typography styles
│   │   └── widgets/             # Shared UI components
│   └── localization/
│       └── locale_keys.g.dart   # Generated localization keys
├── core/
│   ├── constants/               # App constants
│   ├── errors/                  # Error handling
│   ├── network/
│   │   ├── api_client.dart      # Retrofit API client
│   │   ├── fake_api_client.dart # Mock API implementation
│   │   └── interceptors/        # HTTP interceptors
│   ├── utils/                   # Utility functions
│   ├── services/                # Core services
│   └── data/
│       ├── models/              # Freezed data models
│       ├── repos/               # Repository interfaces
│       └── storage/             # Hive storage
└── features/
    ├── home/                    # Home screen
    ├── search/                  # Search functionality
    ├── map/                     # Interactive map
    ├── institution/             # Institution details
    ├── doctor/                  # Doctor profiles
    ├── appointment/             # Appointment management
    ├── auth/                    # Patient authentication
    ├── favorites/               # Favorites management
    ├── top/                     # Top rated content
    └── onboarding/              # Onboarding flow
```

## 🌐 Localization

The app supports three languages:
- **Tajik** (tg) - Primary language
- **Russian** (ru) - Secondary language  
- **English** (en) - Fallback language

Translation files are located in `assets/translations/`.

### Adding New Translations

1. Add keys to all language files in `assets/translations/`
2. Use the key in your code: `'key.path'.tr()`
3. Run `make gen` to regenerate locale keys

## 🎨 Theming

The app uses Material 3 with:
- Dynamic color support
- Light/dark theme
- Custom color palette
- Consistent typography (Inter font)
- Rounded corners (12-24px radius)

## 🔧 Configuration

### Environment Variables

Copy `.env.sample` to `.env` and configure:

```env
# API Configuration
API_BASE_URL=https://api.medhub.tj
API_TIMEOUT=30000

# Firebase Configuration (for future use)
FIREBASE_PROJECT_ID=medhub-tj
FIREBASE_MESSAGING_SENDER_ID=123456789

# Maps Configuration
MAP_TILE_URL=https://tile.openstreetmap.org/{z}/{x}/{y}.png

# Development
DEBUG_MODE=true
LOG_LEVEL=debug
```

## 🧪 Testing

```bash
# Run all tests
make test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage
```

## 📦 Building

### Android
```bash
# Debug build
flutter build apk --debug

# Release build
flutter build apk --release

# App bundle
flutter build appbundle --release
```

### iOS
```bash
# Debug build
flutter build ios --debug

# Release build
flutter build ios --release
```

## 🔒 Security & Privacy

- Patient data stored locally
- No institution/doctor registration in app
- Appointment requests sent to API
- Environment variables for sensitive data
- No secrets committed to repository

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style

- Follow Flutter/Dart conventions
- Use meaningful variable and function names
- Add comments for complex logic
- Write tests for new features
- Run `make format` before committing

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support, email support@medhub.tj or create an issue in this repository.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- OpenStreetMap for map tiles
- Tajikistan Ministry of Health for data
- All contributors and supporters

---

**MEDHUB.TJ** - Making healthcare accessible in Tajikistan 🇹🇯
