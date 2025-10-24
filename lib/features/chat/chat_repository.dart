import '../../core/api_client.dart';
import '../../models/message.dart';

class ChatRepository {
  final ApiClient apiClient;

  ChatRepository({required this.apiClient});

  Future<String> sendMessage(String message, List<Message> history) async {
    final historyMaps = history.map((m) => m.toMap()).toList();
    return await apiClient.sendMessage(message, historyMaps);
  }
}
