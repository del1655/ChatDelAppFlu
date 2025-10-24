import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/api_client.dart';
import 'core/theme_controller.dart';
import 'features/chat/chat_controller.dart';
import 'features/chat/chat_repository.dart';
import 'features/chat/chat_screen.dart';

void main() {
  final apiClient = ApiClient();
  final chatRepository = ChatRepository(apiClient: apiClient);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ChatController(repository: chatRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeController(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();
    final colorSeed = const Color(0xFFEFB8C8); // Rosa pastel

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat Girly ✨',
      themeMode: themeController.themeMode, // 👈 Aquí conectamos el tema dinámico
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: colorSeed,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFDF6F9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFFB45FA0),
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: colorSeed,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1C1B1F),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2C2C2C),
          foregroundColor: Color(0xFFEFB8C8),
          elevation: 0,
        ),
      ),
      home: const ChatScreen(),
    );
  }
}
