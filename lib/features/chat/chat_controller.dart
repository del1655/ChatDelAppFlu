import 'package:flutter/material.dart';
import '../../models/message.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository repository;

  ChatController({required this.repository});

  final List<Message> _messages = [];
  bool _loading = false;

  List<Message> get messages => _messages;
  bool get loading => _loading;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    _messages.add(Message(role: 'user', content: text));
    _loading = true;
    notifyListeners();

    try {
      final response = await repository.sendMessage(text, _messages);
      _messages.add(Message(role: 'assistant', content: response));
    } catch (e) {
      _messages.add(Message(role: 'assistant', content: 'Error: $e'));
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
