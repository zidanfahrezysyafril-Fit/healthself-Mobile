import '../entities/chat_message_entity.dart';

abstract class AiChatRepository {
  Future<List<ChatMessageEntity>> getChatHistory();
  Future<ChatMessageEntity> sendMessage(String message);
}
