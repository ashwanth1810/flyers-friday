import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/feed_screen.dart';
import 'utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const FlyersFridayApp());
}

class FlyersFridayApp extends StatelessWidget {
  const FlyersFridayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlyersFriday',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const FeedScreen(),
    );
  }
}
