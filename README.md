# Instagram Clone 📸

A high-fidelity modern Instagram clone built with Flutter, focusing on performance, clean architecture, and responsive UI.

## 🚀 State Management

This project utilizes **Riverpod** for robust and scalable state management. It handles:
- **Data Fetching:** Efficiently managing post streams and user data.
- **State Updates:** Reactive UI updates during user interactions (likes, comments, etc.).
- **Dependency Injection:** Providing services and repositories throughout the app.

---

## 🏗 Project Structure

The project follows a modular and clean architecture pattern:

```bash
lib/
├── models/      # Data entities (Post, User, Comment, etc.)
├── providers/   # Riverpod providers for global state
├── screens/     # Major UI screens (Home, Profile, Search)
├── services/    # API and Data repositories
├── utils/       # Theme, constants, and helper functions
├── widgets/     # Reusable UI components
└── main.dart    # Application entry point
```

---

## 🛠 Build & Run Instructions

To get the project up and running locally, follow these steps:

### Prerequisites
- Flutter SDK installed ([Guide](https://docs.flutter.dev/get-started/install))
- Dart SDK installed

### Setup
1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd insta
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the application:**
   ```bash
   flutter run
   ```

### Building for Production
- **Android APK:**
  ```bash
  flutter build apk --release
  ```
- **iOS (requires macOS):**
  ```bash
  flutter build ios --release
  ```

---

## ✨ UI Details & Features

- **Responsive Design:** Optimized for various screen sizes and orientations.
- **Custom Typography:** Specifically using **Google Fonts** to match brand aesthetics.
- **Image Caching:** Optimized image loading using **cached_network_image** for a smoother scrolling experience.
- **Modern Aesthetics:** 
  - Clean white theme with minimalist icons.
  - Interactive post feed with like and comment sections.
  - Splash screen for a polished app start.
