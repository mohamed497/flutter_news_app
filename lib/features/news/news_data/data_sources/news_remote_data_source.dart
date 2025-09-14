import 'package:news_app/features/news/news_business/index.dart';

abstract class NewsRemoteDataSource {
  Future<NewsResponse> fetchNews();

  Future<NewsResponse> searchNews(SearchParams params);
}
