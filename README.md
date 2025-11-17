# Koinsave

Koinsave is a modern, responsive Flutter application for managing personal finances. It features a clean dashboard, transaction history, send money modal, authentication screens, and full dark mode support with a toggle. The UI is designed to be intuitive and works across mobile and desktop platforms.

## Features

- Login and Signup screens with validation
- Dashboard with balance card and recent transactions
- Send money modal with form validation and status notifications
- Forgot password flow
- Responsive layouts for mobile and desktop
- Full dark mode support with toggle button

## Getting Started

Follow these steps to set up and run Koinsave locally:

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (version 3.9.2 or higher recommended)
- Dart SDK (comes with Flutter)
- A device or emulator for Android, iOS, or desktop

### Setup Steps

1. **Clone the repository:**
	```sh
	git clone <your-repo-url>
	cd koinsave
	```

2. **Install dependencies:**
	```sh
	flutter pub get
	```

3. **Run the app:**
	```sh
	flutter run
	```
	You can specify a device with `-d <device-id>` if needed.

4. **Build for release:**
	```sh
	flutter build apk   # For Android
	flutter build ios   # For iOS
	flutter build web   # For Web
	```

### Notes

- All assets are located in the `assets/` directory and are included in `pubspec.yaml`.
- The app supports both light and dark themes. Use the toggle button on the dashboard to switch modes.
- For any issues, ensure your Flutter SDK is up to date and run `flutter doctor` to check your environment.

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language](https://dart.dev/)
