import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/news/news_business/index.dart';
import 'package:news_app/features/news/news_presentation/index.dart';

@injectable
class SearchCubit extends Cubit<NewsState> {
  final NewsRepository repo;

  SearchCubit(this.repo) : super(NewsInitial());

  Future<void> searchNews(String query) async {
    emit(NewsLoading());
    try {
      final searchParams = SearchParams(query: query);
      final results = await repo.searchNews(searchParams);
      emit(NewsLoaded(results));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}
