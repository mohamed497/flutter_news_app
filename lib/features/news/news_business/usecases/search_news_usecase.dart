import 'package:news_app/features/news/news_business/index.dart';

class SearchNewsUseCase {
  final NewsRepository repository;

  SearchNewsUseCase(this.repository);

  Future<List<NewsArticle>> call(SearchParams params) {
    return repository.searchNews(params);
  }
}
