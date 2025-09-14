import 'package:injectable/injectable.dart';
import 'package:news_app/features/news/news_business/index.dart';
import 'package:news_app/features/news/news_data/data_sources/news_remote_data_source.dart';

@LazySingleton(as: NewsRepository)
class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<NewsArticle>> getNews() async {
    final response = await remoteDataSource.fetchNews();
    return response.articles;
  }

  @override
  Future<List<NewsArticle>> searchNews(SearchParams params) async {
    final response = await remoteDataSource.searchNews(params);
    return response.articles;
  }
}
