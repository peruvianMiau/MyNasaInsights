import 'package:flutter/material.dart';
import 'package:my_nasa_insights/core/service_locator.dart';
import 'package:my_nasa_insights/core/theme/app_theme.dart';
import 'package:my_nasa_insights/features/home/presentation/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyNasaInsights',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: getIt<HomePage>(),
    );
  }
}
