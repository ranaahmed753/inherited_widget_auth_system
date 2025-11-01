import 'package:flutter/cupertino.dart';
import 'package:inherited_widget/screens/home_screen.dart';
import 'package:inherited_widget/screens/sign_in_screen.dart';
import 'package:inherited_widget/screens/sign_up_screen.dart';
import 'package:inherited_widget/screens/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const signIn = '/signin';
  static const signUp = '/signup';
  static const home = '/home';
  static Map<String, WidgetBuilder> routes = {
    splash: (_) => SplashScreen(),
    signIn: (_) => SignInScreen(),
    signUp: (_) => SignUpScreen(),
    home: (_) => HomeScreen(),
  };
}
