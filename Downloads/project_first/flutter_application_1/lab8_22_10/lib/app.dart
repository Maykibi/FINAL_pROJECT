import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import 'constants/app_colors.dart';
import 'constants/app_strings.dart';

import 'ui/screens/login_screen.dart';
import 'ui/screens/news_screen.dart';
import 'ui/screens/post_detail_screen.dart';
import 'ui/screens/animation_screen.dart';
import 'ui/screens/history_screen.dart';
import 'ui/screens/options_screen.dart';

class FootballNewsApp extends StatelessWidget {
  final bool isLoggedIn;

  const FootballNewsApp({
    super.key,
    required this.isLoggedIn,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Важно для easy_localization
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      title: AppStrings.appTitle,
      theme: ThemeData(
        primaryColor: AppColors.primaryGreen,
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: AppColors.background,
      ),

      initialRoute: isLoggedIn ? '/news' : '/login',

      routes: {
        '/login': (_) => const LoginScreen(),
        '/news': (_) => const NewsScreen(),
        '/animation': (_) => const AnimationScreen(),
        '/history': (_) => const HistoryScreen(),
        '/options': (_) => const OptionsScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/post') {
          final postId = settings.arguments as int;
          return MaterialPageRoute(
            builder: (_) => PostDetailScreen(postId: postId),
          );
        }
        return null;
      },
    );
  }
}


