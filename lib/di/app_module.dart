import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/index.dart';
import 'package:news_app/features/news/news_data/data_sources/news_api_service.dart';

@module
abstract class AppModule {
  @Named('base_url')
  String get baseUrl => "https://newsapi.org/v2/";

  @lazySingleton
  Dio dio(AppInterceptor interceptor, @Named('base_url') String baseUrl) {
    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    dio.interceptors.add(interceptor);
    return dio;
  }

  @Named('api_key')
  String get apiKey => "API_KEY";

  @lazySingleton
  AppInterceptor appInterceptor(
    @Named('api_key') String apiKey,
    LanguagePrefs prefs,
  ) =>
      AppInterceptor(apiKey, prefs);

  @lazySingleton
  NewsApiService newsApiService(Dio dio, @Named('base_url') String baseUrl) =>
      NewsApiService(dio, baseUrl: baseUrl);
}
