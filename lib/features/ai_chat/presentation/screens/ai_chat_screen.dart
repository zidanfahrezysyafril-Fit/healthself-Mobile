import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/ai_chat_provider.dart';
import '../widgets/ai_chat_header.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input_area.dart';
import '../widgets/suggestion_chips.dart';
import '../widgets/typing_indicator.dart';

class AiChatScreen extends ConsumerStatefulWidget {
  const AiChatScreen({super.key});

  @override
  ConsumerState<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends ConsumerState<AiChatScreen> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(aiChatProvider);

    ref.listen(aiChatProvider, (previous, next) {
      if ((previous?.messages.length ?? 0) < next.messages.length ||
          next.isTyping != (previous?.isTyping ?? false)) {
        Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
      }
      
      // Show error snackbar if error changes and is not null
      if (next.errorMessage != null && next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: Theme.of(context).colorScheme.error,
            action: SnackBarAction(
              label: 'Coba Lagi',
              textColor: Theme.of(context).colorScheme.onError,
              onPressed: () {
                ref.read(aiChatProvider.notifier).retryLastMessage();
              },
            ),
          ),
        );
      }
    });

    return Scaffold(
      appBar: const AiChatHeader(),
      body: Column(
        children: [
          Expanded(
            child: chatState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : chatState.messages.isEmpty
                    ? _buildEmptyState(context)
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        reverse: true, // we store newest first in messages array
                        itemCount: chatState.messages.length + (chatState.isTyping ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (chatState.isTyping && index == 0) {
                            return const TypingIndicator();
                          }
                          
                          final messageIndex = chatState.isTyping ? index - 1 : index;
                          final message = chatState.messages[messageIndex];
                          return ChatBubble(message: message);
                        },
                      ),
          ),
          if (chatState.messages.isEmpty && !chatState.isLoading)
            SuggestionChips(
              onSelected: (text) {
                ref.read(aiChatProvider.notifier).sendMessage(text);
              },
            ),
          ChatInputArea(
            onSend: (text) {
              ref.read(aiChatProvider.notifier).sendMessage(text);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              'assets/images/logo.png',
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Halo! Saya HealthSelf AI',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Mulai percakapan pertama Anda\natau pilih salah satu saran di bawah.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
