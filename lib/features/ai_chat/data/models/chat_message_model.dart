import '../../domain/entities/chat_message_entity.dart';

class ChatMessageModel extends ChatMessageEntity {
  const ChatMessageModel({
    required super.id,
    required super.text,
    required super.isUser,
    required super.timestamp,
    super.sources,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    // Handle both RiwayatChat model fields and ChatResource response fields
    final text = json['reply']?.toString() 
        ?? json['respon_bot']?.toString() 
        ?? json['message']?.toString() 
        ?? json['ai_reply']?.toString() 
        ?? '';
    
    final isUser = json['is_user'] == true 
        || json['is_user'] == 1 
        || json['is_user'] == '1'
        || json['pesan_user'] != null; // If it has pesan_user key, it's a history item
    
    return ChatMessageModel(
      id: json['id']?.toString() ?? json['conversation_uuid']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: false, // AI response always false when from API
      timestamp: _parseDate(json['created_at']),
      sources: (json['sources'] as List?)?.map((e) => e.toString()).toList(),
    );
  }

  static DateTime _parseDate(dynamic dateVal) {
    if (dateVal == null) return DateTime.now();
    String dateStr = dateVal.toString();
    // Jika tidak ada huruf 'Z' dan tidak ada offset timezone (seperti +07:00), anggap itu UTC dari Laravel
    if (!dateStr.endsWith('Z') && !dateStr.contains('+') && dateStr.length > 10) {
      dateStr += 'Z';
    }
    return DateTime.tryParse(dateStr)?.toLocal() ?? DateTime.now();
  }
}
