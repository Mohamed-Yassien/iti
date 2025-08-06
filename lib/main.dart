import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:iti_project/features/welcome_screen/welcome_screen_imports.dart'
    show WelcomeScreen;
import 'package:responsive_framework/responsive_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar', 'EG'), Locale('en', 'US')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar', 'EG'),
      startLocale: const Locale('ar', 'EG'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [...context.localizationDelegates],
      supportedLocales: const [Locale('ar', 'EG'), Locale('en', 'US')],
      locale: context.locale,
      builder: (context, child) {
        final botToastBuilder = BotToastInit();
        child = botToastBuilder(context, child);
        return ResponsiveWrapper.builder(
          child,
          defaultScale: true,
          breakpoints: [
            const ResponsiveBreakpoint.resize(450, name: MOBILE),
            const ResponsiveBreakpoint.resize(700, name: TABLET),
            const ResponsiveBreakpoint.resize(1000, name: DESKTOP),
          ],
        );
      },
      home: WelcomeScreen(),
    );
  }
}
