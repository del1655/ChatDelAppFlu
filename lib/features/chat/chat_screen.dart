import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme_controller.dart';
import 'chat_controller.dart';
import 'widgets/message_bubble.dart';
import 'widgets/input_bar.dart';
import 'widgets/typing_indicator.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chatController = context.watch<ChatController>();
    final themeController = context.watch<ThemeController>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.pink[400],
        elevation: 4,
        title: Text(
          'Chat Del',
          style: TextStyle(
            fontSize: 28, // más grande
            fontWeight: FontWeight.w800, // más grueso
            color: themeController.isDarkMode ? Colors.pink[200] : Colors.pink[900],
            fontFamily: 'Georgia',
            shadows: [
              Shadow(
                blurRadius: 4,
                color: Colors.pinkAccent.withOpacity(0.6),
                offset: const Offset(2, 2),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              themeController.isDarkMode
                  ? Icons.wb_sunny_rounded
                  : Icons.nightlight_round,
              color: Colors.white,
            ),
            onPressed: () {
              themeController.toggleTheme(!themeController.isDarkMode);
            },
          ),
        ],
      ),

      body: Stack(
        children: [
          // Imagen de fondo
          Positioned.fill(
            child: Image.asset(
              'assets/images/chatback.png',
              fit: BoxFit.cover,
            ),
          ),
          // Overlay para resaltar mensajes
          Positioned.fill(
            child: Container(
              color: themeController.isDarkMode
                  ? Colors.black.withOpacity(0.4)
                  : Colors.white.withOpacity(0.3),
            ),
          ),
          // Contenido del chat
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                // Lista de mensajes
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 12),
                    itemCount: chatController.messages.length,
                    itemBuilder: (context, index) {
                      final message = chatController.messages[index];
                      final isUser = message.role == 'user';
                      return MessageBubble(
                        text: message.content,
                        isUserMessage: isUser,
                        userColor: Colors.pink[300]!,
                        assistantColor: Colors.purple[300]!,
                      );
                    },
                  ),
                ),
                // Indicador de "pensando..."
                if (chatController.loading) const TypingIndicator(),
                const SizedBox(height: 8),
                // Barra de entrada Liquid Glass
                InputBar(
                  controller: _controller,
                  onSend: (text) {
                    if (text.trim().isNotEmpty) {
                      chatController.sendMessage(text);
                      _controller.clear();
                    }
                  },
                  enabled: !chatController.loading,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
