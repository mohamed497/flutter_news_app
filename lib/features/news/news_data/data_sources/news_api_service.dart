import 'package:dio/dio.dart';
import 'package:news_app/features/news/news_business/index.dart';
import 'package:retrofit/retrofit.dart';

part 'news_api_service.g.dart';

@RestApi()
abstract class NewsApiService {
  factory NewsApiService(Dio dio, {String baseUrl}) = _NewsApiService;

  @GET("everything")
  Future<NewsResponse> fetchNews(@Queries() Map<String, dynamic> queries);

  @GET("everything")
  Future<NewsResponse> searchNews(@Queries() Map<String, dynamic> queries);
}
