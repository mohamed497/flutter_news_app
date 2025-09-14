import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/application/language_cubit.dart';
import 'package:news_app/core/application/theme_cubit.dart';
import 'package:news_app/core/core_ui/theme/app_theme.dart';
import 'package:news_app/di/injection.dart';
import 'package:news_app/localization/localization.dart';
import 'package:news_app/app/routes.dart';
import 'package:news_app/features/news/news_presentation/ui/pages/news_page.dart';

class NewsRootApp extends StatelessWidget {
  const NewsRootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<ThemeCubit>()..loadTheme(),
        ),
        BlocProvider(
          create: (_) => sl<LanguageCubit>()..loadLanguage(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, state) {
              return MaterialApp(
                title: 'News App',
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: themeMode,
                locale: state.locale,
                // ✅ now from LanguageState
                onGenerateRoute: AppRoutes.onGenerateRoute,
                initialRoute: NewsPage.routeName,
                onGenerateTitle: (context) => context.localZ.appTitle,
                localizationsDelegates: LocalizationConfig.delegates,
                supportedLocales: const [
                  Locale('en'),
                  Locale('ar'),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
