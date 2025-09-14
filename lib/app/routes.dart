import 'package:flutter/material.dart';
import 'package:news_app/features/news/news_presentation/index.dart';

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case NewsPage.routeName:
        return MaterialPageRoute(builder: (_) => const NewsPage());
      case SearchPage.routeName:
        return MaterialPageRoute(builder: (_) => const SearchPage());
      case FavoritesPage.routeName:
        return MaterialPageRoute(builder: (_) => const FavoritesPage());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404 - Page not found')),
          ),
        );
    }
  }
}
