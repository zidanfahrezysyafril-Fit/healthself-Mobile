import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/repositories/ai_chat_repository.dart';
import '../datasources/ai_chat_remote_datasource.dart';

final aiChatRepositoryProvider = Provider<AiChatRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AiChatRepositoryImpl(AiChatRemoteDataSource(dio));
});

class AiChatRepositoryImpl implements AiChatRepository {
  final AiChatRemoteDataSource remoteDataSource;

  AiChatRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ChatMessageEntity>> getChatHistory() {
    return remoteDataSource.getChatHistory();
  }

  @override
  Future<ChatMessageEntity> sendMessage(String message) {
    return remoteDataSource.sendMessage(message);
  }
}
