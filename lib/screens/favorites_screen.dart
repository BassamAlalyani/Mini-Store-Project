import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: ListView.builder(
        itemCount: fav.favorites.length,
        itemBuilder: (context, index) {
          final item = fav.favorites[index];

          return ListTile(
            title: Text(item.title),
            subtitle: Text("\$${item.price}"),
          );
        },
      ),
    );
  }
}