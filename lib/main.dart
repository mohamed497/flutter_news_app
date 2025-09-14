import 'package:flutter/material.dart';
import 'package:news_app/app/app.dart';
import 'package:news_app/di/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const NewsRootApp());
}
