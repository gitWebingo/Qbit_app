import 'package:flutter/material.dart';
import 'package:qbit/navbar_screen.dart';
import 'package:qbit/profile_screen.dart';
import 'package:qbit/quiz_intro_screen.dart';
import 'package:qbit/quiz_question_screen.dart';
import 'package:qbit/quiz_result_screen.dart';
import 'package:qbit/statistic_screen.dart';
import 'package:qbit/answer_feedback_screen.dart';
import 'package:qbit/category_list_screen.dart';
import 'package:qbit/home_screen.dart';
import 'package:qbit/login_screen.dart';
import 'package:qbit/onboarding_screen.dart';
import 'package:qbit/quiz_review_screen.dart';

import 'package:qbit/services/quiz_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await QuizStorageService.init(); // Initialize Hive storage

  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const NavBarScreen() : const OnboardingScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const NavBarScreen(),
        '/statistics': (context) => const StatisticsScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/categories': (context) => const CategoryListScreen(),
        '/quiz-intro': (context) => const QuizIntroScreen(),
        '/quiz': (context) => const QuizQuestionScreen(),
        '/feedback': (context) => const AnswerFeedbackScreen(),
        '/result': (context) => const QuizResultScreen(),
        '/review': (context) => const QuizReviewScreen(),
      },
    );
  }
}
