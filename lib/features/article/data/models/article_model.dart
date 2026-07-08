import '../../domain/entities/article_entity.dart';
import '../../../../core/network/api_constants.dart';

class ArticleModel extends ArticleEntity {
  const ArticleModel({
    required super.id,
    required super.title,
    required super.category,
    required super.imageUrl,
    required super.author,
    required super.date,
    required super.content,
    required super.slug,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'].toString(),
      title: json['title']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Umum',
      imageUrl: _parseImageUrl(json['image_url']?.toString() ?? ''),
      author: json['author']?.toString() ?? 'Admin',
      date: json['date']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
    );
  }

  static String _parseImageUrl(String rawUrl) {
    if (rawUrl.isEmpty) return '';
    if (rawUrl.contains('/storage/')) {
      final parts = rawUrl.split('/storage/');
      return '${ApiConstants.baseUrl}/storage/${parts.last}';
    }
    return rawUrl.replaceAll('http://localhost', ApiConstants.baseUrl);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'image_url': imageUrl,
      'author': author,
      'date': date,
      'content': content,
      'slug': slug,
    };
  }
}
