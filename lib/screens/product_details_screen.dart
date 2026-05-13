import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Column(
        children: [
          Image.network(product.image),
          Text(product.title),
          Text("\$${product.price}"),
          Text(product.description),

          ElevatedButton(
            onPressed: () {
              Provider.of<CartProvider>(
                context,
                listen: false,
              ).addToCart(product);
            },
            child: const Text("Add To Cart"),
          ),

          ElevatedButton(
            onPressed: () {
              Provider.of<FavoriteProvider>(
                context,
                listen: false,
              ).addToFavorites(product);
            },
            child: const Text("Add To Favorites"),
          ),
        ],
      ),
    );
  }
}