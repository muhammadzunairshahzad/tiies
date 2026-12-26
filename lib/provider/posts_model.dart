class PostsModel {
  final int userId;
  final int id;
  final String title;
  final String body;
  bool isFavorite;

  PostsModel({
    required this.userId,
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
      userId: json['userId'] ?? 0,
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
