import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_app_hortifruit/presentation/pages/intro_page.dart';

import 'core/routes/app_router.dart';
import 'core/routes/app_routes.dart';
import 'presentation/helpers/app_color.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.intro,
      onGenerateRoute: AppRouter.genereteRoute,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: AppColors.textDark,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const IntroPage(),
    );
  }
}
