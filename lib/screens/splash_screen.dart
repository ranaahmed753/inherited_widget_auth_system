import 'package:flutter/material.dart';
import 'package:inherited_widget/routes/app_routes.dart';
import 'package:inherited_widget/states/auth_inherited_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthInheritedWidget.of(context);
    Future.delayed(const Duration(seconds: 1), () {
      if (auth.user == null) {
        Navigator.pushReplacementNamed(context, AppRoutes.signIn);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    });
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("SplashScreen")),
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
