class NewsModel {
  final String title;
  final String source;
  final String imageUrl;
  final String readTime;
  final String category;
  final String description;
  final String content;
  final String url;
  final String publishedAt;

  NewsModel({
    required this.title,
    required this.source,
    required this.imageUrl,
    required this.readTime,
    required this.category,
    required this.description,
    required this.content,
    required this.url,
    required this.publishedAt,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    String sourceName = 'Unknown';
    if (json['source'] is Map) {
      sourceName = json['source']['name'] ?? 'Unknown';
    } else if (json['source'] is String) {
      sourceName = json['source'];
    }

    return NewsModel(
      title: json['title'] ?? '',
      source: sourceName,
      imageUrl: json['image'] ?? json['imageUrl'] ?? '',
      readTime: json['readTime'] ?? "5 min read",
      category: json['category'] ?? "General",
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      url: json['url'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'source': source,
      'imageUrl': imageUrl,
      'readTime': readTime,
      'category': category,
      'description': description,
      'content': content,
      'url': url,
      'publishedAt': publishedAt,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NewsModel &&
          runtimeType == other.runtimeType &&
          url == other.url;

  @override
  int get hashCode => url.hashCode;
}
