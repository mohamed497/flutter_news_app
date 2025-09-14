import 'package:dio/dio.dart';
import 'package:news_app/core/index.dart';
import 'package:news_app/utils/logger.dart';

class AppInterceptor extends Interceptor {
  final String apiKey;
  final LanguagePrefs prefs;

  AppInterceptor(this.apiKey, this.prefs);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.queryParameters['apiKey'] = apiKey;

    final langCode = prefs.loadLanguage();
    options.queryParameters['language'] = langCode.code;

    appLogger.i("➡️ [REQUEST] ${options.method} ${options.uri}");
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    appLogger.d(
        "✅ [RESPONSE] ${response.statusCode} ${response.requestOptions.uri}");
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    appLogger.e("❌ [ERROR] ${err.type} -> ${err.message}",
        error: err, stackTrace: err.stackTrace);
    super.onError(err, handler);
  }
}
