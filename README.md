# News App

A Flutter application that fetches and displays news articles about Bitcoin using the NewsAPI.

## Features

- Fetches latest Bitcoin news from NewsAPI
- Displays news articles in a scrollable list
- Shows article images with cached network images
- Implements Bloc pattern for state management
- Handles loading, error, and success states
- Clean and simple UI with Material Design

## Screenshots

*(Add screenshots here if available)*

## Getting Started

### Prerequisites

- Flutter SDK (^3.10.4)
- Dart SDK (^3.10.4)
- A valid NewsAPI key (currently hardcoded for demonstration)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd practice
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── core/
│   └── app_dialogue/         # App dialogs
├── data/
│   ├── api/
│   │   └── home_api.dart     # API service for NewsAPI
│   └── model/
│       └── model.dart        # Data models (News, Articles)
├── home_screen/
│   ├── screens/
│   │   └── home_screen.dart  # Main home screen
│   └── widgets/
│       └── image_item_widget.dart  # News item widget
└── view_model/
    ├── home_cubit.dart       # Bloc cubit for state management
    └── home_state.dart       # State classes
```

## Architecture

This app uses the **Bloc (Business Logic Component)** pattern for state management:

- **HomeCubit**: Manages the business logic for fetching news
- **HomeState**: Defines the different states (Loading, Error, Success)
- **HomeApi**: Handles API calls to NewsAPI
- **Models**: Data classes for parsing JSON responses

## Dependencies

- `flutter_bloc`: State management
- `http`: HTTP client for API calls
- `cached_network_image`: Image caching and loading
- `cupertino_icons`: iOS style icons

## API Usage

The app uses [NewsAPI](https://newsapi.org/) to fetch Bitcoin-related news articles. The API key is currently hardcoded in `lib/data/api/home_api.dart` for demonstration purposes. In a production app, you should:

1. Store the API key securely (e.g., using environment variables)
2. Handle API rate limits
3. Implement proper error handling for API failures

## Contributing

This is a practice project. Feel free to fork and experiment with new features!

## License

This project is for educational purposes only.
