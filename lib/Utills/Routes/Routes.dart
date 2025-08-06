import 'package:flutter/material.dart';
import 'package:state_management/Utills/Routes/Routes_Names.dart';
import 'package:state_management/View/Brightness_Screen/Brightness_Exa_View.dart';
import 'package:state_management/View/Count_Screen/Count_Exa_View.dart';
import 'package:state_management/View/DarkLight_Screen/DarkLight_Exa_View.dart';
import 'package:state_management/View/Home_Screen/Home_Screen_View.dart';
import '../../View/Splash_Screen/Splash_Screen_View.dart';


class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {


    switch (settings.name) {
      case RoutesNames.SplashScreen:
        return fadeRoute(SplashScreen());

      case RoutesNames.homescreen:
        return fadeRoute(HomeScreenView());

      case RoutesNames.brightnesscreen:
        return fadeRoute(BrightnessExaView());

      case RoutesNames.counterscreen:
        return fadeRoute(CountExaView());

      case RoutesNames.darklightscreen:
        return fadeRoute(DarklightExaView());

      default:
        return MaterialPageRoute(
          builder: (BuildContext contesx) =>
          const Scaffold(
            body: Center(
              child: Text('No route defined for this path'),
            ),
          ),
        );
    }
  }
}

Route<dynamic> fadeRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 1),
  );
}