class Message {
  final String role; // 'user' o 'assistant'
  final String content;

  Message({required this.role, required this.content});

  Map<String, String> toMap() => {
    'role': role,
    'content': content,
  };
}
