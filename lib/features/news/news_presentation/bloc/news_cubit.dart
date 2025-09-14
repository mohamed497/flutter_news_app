import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/index.dart';
import 'package:news_app/features/news/news_business/index.dart';

part 'news_state.dart';

@injectable
class NewsCubit extends Cubit<NewsState> {
  final GetNewsUseCase getNews;

  NewsCubit(this.getNews) : super(NewsInitial());

  Future fetchNews() async {
    try {
      emit(NewsLoading());
      final articles = await getNews(NoParams());
      emit(NewsLoaded(articles));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}
