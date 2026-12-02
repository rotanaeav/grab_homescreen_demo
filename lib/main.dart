import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/grab_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: GrabColors.primary,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const GrabApp());
}

class GrabApp extends StatelessWidget {
  const GrabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: GrabColors.primary,
        scaffoldBackgroundColor: GrabColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: GrabColors.primary,
          primary: GrabColors.primary,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
