# Karballa — Real Estate App

A real estate app for browsing and exploring properties, with map-based search and rich media listings.

## Features

- Property listings with photos and video (video_player + thumbnails)
- Map-based property discovery (Google Maps)
- Property details with rich media
- Push notifications (Firebase Cloud Messaging)
- Analytics and crash reporting (Firebase Analytics, Crashlytics)
- Offline-first caching with Hive
- Multi-language support (intl)

## Tech stack

- Flutter / Dart
- State management: BLoC/Cubit (flutter_bloc, hydrated_bloc)
- Networking: Dio + Retrofit, HTTP/2, cache and smart-retry interceptors
- Dependency injection: get_it + injectable
- Immutable models: Freezed
- Firebase: Cloud Messaging, Analytics, Crashlytics
- Local storage: Hive
