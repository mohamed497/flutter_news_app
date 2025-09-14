import 'package:injectable/injectable.dart';
import 'package:news_app/features/news/news_business/index.dart';
import 'package:news_app/features/news/news_data/data_sources/news_remote_data_source.dart';
import 'package:news_app/features/news/news_data/data_sources/news_api_service.dart';

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final NewsApiService apiService;

  NewsRemoteDataSourceImpl(this.apiService);

  @override
  Future<NewsResponse> fetchNews() {
    final query = {
      "domains": "wsj.com",
      "sortBy": "publishedAt",
    };
    return apiService.fetchNews(query);
  }

  @override
  Future<NewsResponse> searchNews(SearchParams params) {
    return apiService.searchNews(params.toQueryMap());
  }
}
