import 'package:injectable/injectable.dart';
import 'package:news_app/core/index.dart';
import 'package:news_app/features/news/news_business/index.dart';

@injectable
class GetNewsUseCase implements UseCase<List<NewsArticle>, NoParams> {
  final NewsRepository repository;

  GetNewsUseCase(this.repository);

  @override
  Future<List<NewsArticle>> call(NoParams params) {
    return repository.getNews();
  }
}
