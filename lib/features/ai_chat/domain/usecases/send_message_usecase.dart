import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../entities/chat_message_entity.dart';
import '../repositories/ai_chat_repository.dart';
import '../../data/repositories/ai_chat_repository_impl.dart';

final sendMessageUseCaseProvider = Provider<SendMessageUseCase>((ref) {
  final repository = ref.watch(aiChatRepositoryProvider);
  return SendMessageUseCase(repository);
});

class SendMessageUseCase {
  final AiChatRepository repository;

  SendMessageUseCase(this.repository);

  Future<ChatMessageEntity> execute(String message) {
    return repository.sendMessage(message);
  }
}
