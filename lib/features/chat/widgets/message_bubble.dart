import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isUserMessage;
  final Color userColor;
  final Color assistantColor;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isUserMessage,
    this.userColor = const Color(0xFFFFC0CB),
    this.assistantColor = const Color(0xFFD8BFD8),
  });

  @override
  Widget build(BuildContext context) {
    final color = isUserMessage ? userColor : assistantColor;
    final alignment = isUserMessage ? Alignment.centerRight : Alignment.centerLeft;

    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: color.withOpacity(0.85),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(24),
            topRight: const Radius.circular(24),
            bottomLeft: Radius.circular(isUserMessage ? 24 : 6),
            bottomRight: Radius.circular(isUserMessage ? 6 : 24),
          ),
          boxShadow: [
            BoxShadow(
              color: isUserMessage
                  ? Colors.pinkAccent.withOpacity(0.5)
                  : Colors.purpleAccent.withOpacity(0.5),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
