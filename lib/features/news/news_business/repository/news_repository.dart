import 'package:news_app/features/news/news_business/index.dart';

abstract class NewsRepository {
  Future<List<NewsArticle>> getNews();

  Future<List<NewsArticle>> searchNews(SearchParams params);
}
