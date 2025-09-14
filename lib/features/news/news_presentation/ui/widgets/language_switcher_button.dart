import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/index.dart';

class LanguageSwitcherButton extends StatelessWidget {
  const LanguageSwitcherButton({super.key});

  @override
  Widget build(BuildContext context) {
    final langState = context.watch<LanguageCubit>().state;
    final lang = langState.appLocale;

    return IconButton(
      icon: Icon(lang == AppLocale.en ? Icons.language : Icons.translate),
      tooltip: lang == AppLocale.en ? 'عربي' : 'English',
      onPressed: () {
        context.read<LanguageCubit>().changeLanguage(
              lang == AppLocale.en ? AppLocale.ar : AppLocale.en,
            );
      },
    );
  }
}
