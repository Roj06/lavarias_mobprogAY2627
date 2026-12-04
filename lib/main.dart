import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'constants.dart';

void main() => runApp(const LavariasLabAct2AApp());

class LavariasLabAct2AApp extends StatelessWidget {
  const LavariasLabAct2AApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: appName,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: brandPrimary,
              secondary: brandSecondary,
              surface: brandSurface,
            ).copyWith(
              primary: brandPrimary,
              secondary: brandSecondary,
              surface: brandSurface,
              outlineVariant: brandMuted,
            ),
            scaffoldBackgroundColor: appBackground,
            dividerColor: brandMuted,
            appBarTheme: const AppBarTheme(
              backgroundColor: brandSurface,
              foregroundColor: brandDark,
              surfaceTintColor: Colors.transparent,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: brandSurface,
              selectedItemColor: brandPrimary,
              unselectedItemColor: brandMuted,
              type: BottomNavigationBarType.fixed,
            ),
          ),
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
