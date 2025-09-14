// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:news_app/core/application/language_cubit.dart' as _i1064;
import 'package:news_app/core/application/theme_cubit.dart' as _i636;
import 'package:news_app/core/core_ui/language/language_prefs.dart' as _i23;
import 'package:news_app/core/core_ui/theme/theme_prefs.dart' as _i81;
import 'package:news_app/core/index.dart' as _i336;
import 'package:news_app/core/shared_pref/shared_prefs_helper.dart' as _i602;
import 'package:news_app/di/app_module.dart' as _i824;
import 'package:news_app/di/register_module.dart' as _i951;
import 'package:news_app/features/news/news_business/index.dart' as _i940;
import 'package:news_app/features/news/news_business/usecases/get_news_use_case.dart'
    as _i691;
import 'package:news_app/features/news/news_data/data_sources/news_api_service.dart'
    as _i65;
import 'package:news_app/features/news/news_data/data_sources/news_remote_data_source.dart'
    as _i713;
import 'package:news_app/features/news/news_data/data_sources/news_remote_data_source_impl.dart'
    as _i462;
import 'package:news_app/features/news/news_data/repositories/news_repository_impl.dart'
    as _i452;
import 'package:news_app/features/news/news_presentation/bloc/news_cubit.dart'
    as _i169;
import 'package:news_app/features/news/news_presentation/bloc/search_cubit.dart'
    as _i86;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.factory<String>(
      () => appModule.apiKey,
      instanceName: 'api_key',
    );
    gh.lazySingleton<_i602.SharedPrefHelper>(
        () => _i602.SharedPrefHelper(gh<_i460.SharedPreferences>()));
    gh.factory<String>(
      () => appModule.baseUrl,
      instanceName: 'base_url',
    );
    gh.lazySingleton<_i23.LanguagePrefs>(
        () => _i23.LanguagePrefs(gh<_i602.SharedPrefHelper>()));
    gh.lazySingleton<_i81.ThemePrefs>(
        () => _i81.ThemePrefs(gh<_i602.SharedPrefHelper>()));
    gh.factory<_i636.ThemeCubit>(() => _i636.ThemeCubit(gh<_i81.ThemePrefs>()));
    gh.lazySingleton<_i336.AppInterceptor>(() => appModule.appInterceptor(
          gh<String>(instanceName: 'api_key'),
          gh<_i336.LanguagePrefs>(),
        ));
    gh.factory<_i1064.LanguageCubit>(
        () => _i1064.LanguageCubit(gh<_i336.LanguagePrefs>()));
    gh.lazySingleton<_i361.Dio>(() => appModule.dio(
          gh<_i336.AppInterceptor>(),
          gh<String>(instanceName: 'base_url'),
        ));
    gh.lazySingleton<_i65.NewsApiService>(() => appModule.newsApiService(
          gh<_i361.Dio>(),
          gh<String>(instanceName: 'base_url'),
        ));
    gh.lazySingleton<_i713.NewsRemoteDataSource>(
        () => _i462.NewsRemoteDataSourceImpl(gh<_i65.NewsApiService>()));
    gh.lazySingleton<_i940.NewsRepository>(
        () => _i452.NewsRepositoryImpl(gh<_i713.NewsRemoteDataSource>()));
    gh.factory<_i86.SearchCubit>(
        () => _i86.SearchCubit(gh<_i940.NewsRepository>()));
    gh.factory<_i691.GetNewsUseCase>(
        () => _i691.GetNewsUseCase(gh<_i940.NewsRepository>()));
    gh.factory<_i169.NewsCubit>(
        () => _i169.NewsCubit(gh<_i940.GetNewsUseCase>()));
    return this;
  }
}

class _$RegisterModule extends _i951.RegisterModule {}

class _$AppModule extends _i824.AppModule {}
