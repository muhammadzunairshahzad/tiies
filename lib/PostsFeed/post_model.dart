class PostModel {
  final int id;
  final int userId;
  final String title;
  final String body;

  PostModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  // Factory constructor: converts raw JSON Map -> Typed Dart Object
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 1,
      title: json['title'] ?? 'Untitled Post',
      body: json['body'] ?? 'No content available.',
    );
  }

  // Converts Dart Object -> JSON Map for HTTP POST
  Map<String, dynamic> toJson() {
    return {'userId': userId, 'title': title, 'body': body};
  }
}
