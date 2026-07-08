class ArticleEntity {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final String author;
  final String date;
  final String content;
  final String slug;

  const ArticleEntity({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.author,
    required this.date,
    required this.content,
    required this.slug,
  });
}
