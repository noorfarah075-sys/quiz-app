import 'package:flutter/material.dart';
import 'package:quiz_app/core/screen/unknown_route.dart';
import 'package:quiz_app/view/answer_page/screen/answer_screen.dart';
import 'package:quiz_app/view/home/screen/splash_page.dart';
import 'package:quiz_app/view/login_page/screen/login_page.dart';
import 'package:quiz_app/view/onbourding_screen/screen/onbourding.dart';
import 'package:quiz_app/view/quiz_page/screens/quiz_page.dart';


class RoutesManager {
  RoutesManager._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget page;
    switch (settings.name) {
      case RoutesName.splashRoute:
        page = SplashPage();
      case RoutesName.onBoardingRoute:
        page = OnbourdingPage();
      case RoutesName.loginRoute:
        page = LoginPage();
      case RoutesName.quizScreenRoute:
        page = QuizPage();
      case RoutesName.answerScreenRoute:
        page = AnswerScreen();

      default:
        page = UnknownRoute();
    }
    return MaterialPageRoute(builder: (context) => page, settings: settings);
  }
}

class RoutesName {
  RoutesName._();

  static const String splashRoute = "/";
  static const String onBoardingRoute = "/onBoarding";
  static const String loginRoute = "/loginRoute";
  static const String quizScreenRoute = "/quizScreen";
  static const String answerScreenRoute = "/answerScreen";
}