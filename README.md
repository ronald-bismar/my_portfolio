# My Portfolio

A responsive personal portfolio application built with Flutter. This app showcases my skills, projects, and experience in a clean, modern interface that adapts to different screen sizes including mobile, tablet, and desktop.

## Features

- **Responsive Design**: Optimized layout for mobile, tablet, and desktop devices
- **Dark/Light Theme**: Toggle between dark and light themes
- **About Me Section**: Cards displaying personal information and skills
- **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- **Modern UI**: Clean and intuitive user interface

## Screenshots

*(Add screenshots here if available)*

## Getting Started

### Prerequisites

- Flutter SDK (version 3.0 or higher)
- Dart SDK
- Android Studio or VS Code with Flutter extensions

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/my_portfolio.git
   cd my_portfolio
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

### Building for Different Platforms

#### Android
```bash
flutter build apk
```

#### iOS
```bash
flutter build ios
```

#### Web
```bash
flutter build web
```

#### Desktop (Windows/macOS/Linux)
```bash
flutter build windows
flutter build macos
flutter build linux
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── constants.dart            # App constants
├── aspects/
│   ├── osandroid.dart        # Android-specific code
│   └── osios.dart            # iOS-specific code
├── responsive/
│   ├── responsive_layout.dart # Responsive layout logic
│   ├── mobile_body.dart      # Mobile layout
│   ├── tablet_body.dart      # Tablet layout
│   └── desktop_body.dart     # Desktop layout
├── themes/
│   ├── app_colors.dart       # Color definitions
│   ├── app_theme.dart        # Theme configurations
│   └── theme_provider.dart   # Theme provider
└── widgets/
    ├── about_me_cards.dart   # About me cards widget
    └── header/               # Header widgets
        └── presentacion/     # Presentation components
```

## Technologies Used

- **Flutter**: UI toolkit for building natively compiled applications
- **Dart**: Programming language optimized for building mobile, desktop, server, and web applications
- **Provider**: State management solution

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contact

For any questions or suggestions, please reach out to [your email] or create an issue in this repository.
