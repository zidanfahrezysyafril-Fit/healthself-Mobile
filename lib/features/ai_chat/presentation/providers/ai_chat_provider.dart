import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/usecases/get_chat_history_usecase.dart';
import '../../domain/usecases/send_message_usecase.dart';
import 'ai_chat_state.dart';

import '../../../profile/presentation/providers/profile_provider.dart';

final aiChatProvider = NotifierProvider<AiChatNotifier, AiChatState>(() {
  return AiChatNotifier();
});

class AiChatNotifier extends Notifier<AiChatState> {
  @override
  AiChatState build() {
    // Attempt to load history when provider is initialized
    Future.microtask(() => loadHistory());
    return const AiChatState();
  }

  Future<void> loadHistory() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final getHistory = ref.read(getChatHistoryUseCaseProvider);
      final history = await getHistory.execute();
      state = state.copyWith(
        messages: history.reversed.toList(), // Assuming oldest first from API
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMsg = ChatMessageEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    // Optimistically add user message and show typing
    state = state.copyWith(
      messages: [userMsg, ...state.messages], // Newest first
      isTyping: true,
      clearError: true,
    );

    try {
      final sendMsg = ref.read(sendMessageUseCaseProvider);
      final aiMsg = await sendMsg.execute(text);

      state = state.copyWith(
        messages: [aiMsg, ...state.messages],
        isTyping: false,
      );
      
      // Update profile stats
      ref.read(profileProvider.notifier).fetchProfile();
    } catch (e) {
      state = state.copyWith(
        isTyping: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> retryLastMessage() async {
    // Find the last user message
    final messages = state.messages;
    if (messages.isEmpty) return;
    
    // Assuming messages are newest first
    final lastMsg = messages.firstWhere((m) => m.isUser, orElse: () => messages.first);
    if (!lastMsg.isUser) return;

    // Remove any previous error and show typing
    state = state.copyWith(
      isTyping: true,
      clearError: true,
    );

    try {
      final sendMsg = ref.read(sendMessageUseCaseProvider);
      final aiMsg = await sendMsg.execute(lastMsg.text);

      state = state.copyWith(
        messages: [aiMsg, ...state.messages],
        isTyping: false,
      );
      
      // Update profile stats
      ref.read(profileProvider.notifier).fetchProfile();
    } catch (e) {
      state = state.copyWith(
        isTyping: false,
        errorMessage: e.toString(),
      );
    }
  }

  void clearChat() {
    state = const AiChatState();
  }
}
