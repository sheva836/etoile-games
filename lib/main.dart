import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/store_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => StoreProvider(),
      child: const EtoileApp(),
    ),
  );
}

class EtoileApp extends StatelessWidget {
  const EtoileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Etoile Games',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const HomeScreen(),
    );
  }
}
