import 'package:app_tiktok_copy/config/theme/app_theme.dart';
import 'package:app_tiktok_copy/presentation/providers/discover_provider.dart';
import 'package:app_tiktok_copy/presentation/screens/discover/discover_creen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => DiscoverProvider()..loadNexPage(),
        )
      ],
      child: MaterialApp(
        title: 'TecTock',
        theme: AppTheme().getTheme(),
        debugShowCheckedModeBanner: false,
        home: DiscoverScreen()

      ),
    );
  }
}