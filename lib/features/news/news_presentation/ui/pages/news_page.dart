import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/index.dart';
import 'package:news_app/di/injection.dart';
import 'package:news_app/features/news/news_presentation/index.dart';
import 'package:news_app/localization/localization.dart';

class NewsPage extends StatelessWidget {
  static const routeName = '/';

  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<NewsCubit>()..fetchNews(),
      child: BlocListener<LanguageCubit, LanguageState>(
        listener: (context, state) {
          context.read<NewsCubit>().fetchNews();
        },
        child: const NewsPageContent(),
      ),
    );
  }
}

class NewsPageContent extends StatelessWidget {
  const NewsPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.localZ.appTitle,
      actions: [
        const LanguageSwitcherButton(),
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            Navigator.pushNamed(context, SearchPage.routeName);
          },
        ),
        IconButton(
          icon: const Icon(Icons.brightness_6),
          onPressed: () => context.read<ThemeCubit>().toggleTheme(),
        ),
      ],
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          return switch (state) {
            NewsLoading() => const AppLoaderWidget(),
            NewsLoaded(:final articles) => articles.isEmpty
                ? EmptyStateWidget(
                    message: context.localZ.news_screen_no_articles_available)
                : ListView.builder(
                    itemCount: articles.length,
                    itemBuilder: (_, index) => NewsCard(
                      article: articles[index],
                      onTap: () {
                        // TODO: Navigate to details page
                      },
                    ),
                  ),
            NewsError(:final message) => AppErrorWidget(
                message: message,
                onRetry: () => context.read<NewsCubit>().fetchNews(),
              ),
            _ => const SizedBox(),
          };
        },
      ),
    );
  }
}
