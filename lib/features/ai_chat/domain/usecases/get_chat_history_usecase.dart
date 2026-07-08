import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../entities/chat_message_entity.dart';
import '../repositories/ai_chat_repository.dart';
import '../../data/repositories/ai_chat_repository_impl.dart';

final getChatHistoryUseCaseProvider = Provider<GetChatHistoryUseCase>((ref) {
  final repository = ref.watch(aiChatRepositoryProvider);
  return GetChatHistoryUseCase(repository);
});

class GetChatHistoryUseCase {
  final AiChatRepository repository;

  GetChatHistoryUseCase(this.repository);

  Future<List<ChatMessageEntity>> execute() {
    return repository.getChatHistory();
  }
}
