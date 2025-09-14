import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/index.dart';
import 'package:news_app/di/injection.dart';
import 'package:news_app/features/news/news_presentation/index.dart';
import 'package:news_app/localization/localization.dart';

class SearchPage extends StatelessWidget {
  static const routeName = '/search';

  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SearchCubit>(),
      child: const SearchPageContent(),
    );
  }
}

class SearchPageContent extends StatelessWidget {
  const SearchPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();

    return AppScaffold(
      title: context.localZ.search_screen_title,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: context.localZ.search_screen_hint_text_search,
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                cubit.searchNews(value);
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchCubit, NewsState>(
              builder: (context, state) {
                return switch (state) {
                  NewsLoading() => const AppLoaderWidget(),
                  NewsLoaded(:final articles) => articles.isEmpty
                      ? EmptyStateWidget(
                          message:
                              context.localZ.search_screen_no_results_found)
                      : ListView.builder(
                          itemCount: articles.length,
                          itemBuilder: (_, i) => NewsCard(
                            article: articles[i],
                            onTap: () {},
                          ),
                        ),
                  NewsError(:final message) =>
                    AppErrorWidget(message: message, onRetry: () {}),
                  _ => const SizedBox(),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}
