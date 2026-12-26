import 'package:tiie/products/rating_model.dart';

class ProductModel {
  final int id;
  final double price;
  final String description;
  final String category;
  final String title;
  final String image;
  final Rating rating;

  ProductModel({
    required this.id,
    required this.price,
    required this.description,
    required this.category,
    required this.title,
    required this.rating,
    required this.image,
  });

  // Factory constructor: converts raw JSON Map -> Typed Dart Object
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      price: double.parse("${json['price']}"),
      description: json['description'] ?? "No description found.",
      category: json['category'] ?? "No category found.",
      title: json['title'] ?? 'Untitled Post',
      image: json['image'] ?? "",
      rating: json['rating'] != null
          ? Rating.fromJson(json['rating'])
          : Rating(rate: 0.0, count: 0),
    );
  }

  // Converts Dart Object -> JSON Map for HTTP POST
  Map<String, dynamic> toJson() {
    return {
      // 'price': price,
      'description': description,
      'category': category,
      'title': title,
      'image': image,
      'rating': rating.toJson(),
    };
  }
}
