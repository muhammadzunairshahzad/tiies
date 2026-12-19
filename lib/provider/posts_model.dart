class PostsModel {
  final int id;
  final String title;
  final String body;
  bool isFavorite;

  PostsModel({
    required this.id,
    required this.title,
    required this.body,
    this.isFavorite = false,
  });

  factory PostsModel.fromJson(Map<String, dynamic> json) {
    return PostsModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Untitled',
      body: json['body'] ?? '',
    );
  }
}
