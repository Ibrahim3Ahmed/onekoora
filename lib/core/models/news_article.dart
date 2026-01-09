class NewsArticle {
  final String title;
  final String? description;
  final String? imageUrl;
  final String? sourceUrl;
  final String? publishedAt;
  final String? sourceName;
  final String? content;

  NewsArticle({
    required this.title,
    this.description,
    this.imageUrl,
    this.sourceUrl,
    this.publishedAt,
    this.sourceName,
    this.content,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'] ?? '',
      description: json['description'],
      imageUrl: json['image_url'],
      sourceUrl: json['link'],
      publishedAt: json['pubDate'],
      sourceName: json['source_id'],
      content: json['content'],
    );
  }
}
