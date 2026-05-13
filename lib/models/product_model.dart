import 'dart:ui';

class Product {
  final String id;
  final String title;
  final double price;
  final String image;
  final String description;
  final String category;
  late final Color color;

  Product({
    required this.color,
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.description,
    required this.category,
  });
}
