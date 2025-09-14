import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  static const routeName = '/favorites';

  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favorites')),
      body: Center(child: Text('Your favorites will appear here')),
    );
  }
}
