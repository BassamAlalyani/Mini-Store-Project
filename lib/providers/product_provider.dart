import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/product_model.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _products = products;

  List<Product> get allProducts => _products;

  List<String> get categories {
    return _products.map((e) => e.category).toSet().toList();
  }

  List<Product> getByCategory(String category) {
    return _products
        .where((product) => product.category == category)
        .toList();
  }
}