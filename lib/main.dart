import 'package:flutter/material.dart';
import 'screen/splash_screen.dart';
import 'screen/onboarding_screen.dart';
import 'screen/home_screen.dart';
import 'screen/task_screen_rules.dart';
import 'screen/web_view_task.dart';
import 'screen/rewarding_levels_screen.dart';
import 'screen/login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),  // Start with SplashScreen, then navigate to Login
      routes: {
        '/onboarding': (context) => OnboardingScreen(),
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),
        '/taskRules': (context) => TaskRulesScreen(),
        '/webViewTask': (context) => WebViewTaskScreen(),
        '/rewardingLevels': (context) => RewardingLevelsScreen(),
      },
    );
  }
}
