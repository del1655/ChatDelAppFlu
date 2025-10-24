// lib/config.dart
const String backendBaseUrl = String.fromEnvironment(
  'BACKEND_URL',
  defaultValue: 'http://10.0.2.2:8000',
);

// Uso rápido: flutter run --dart-define=BACKEND_URL=http://192.168.1.42:8000
