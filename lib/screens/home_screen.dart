import 'package:flutter/material.dart';
import 'package:inherited_widget/core/widgets/app_button.dart';
import 'package:inherited_widget/routes/app_routes.dart';
import 'package:inherited_widget/states/auth_inherited_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthInheritedWidget.of(context);
    handleSignOut() async {
      await auth.onSignOut();
      Navigator.pushReplacementNamed(context, AppRoutes.signIn);
    }

    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Welcome to ${auth.user?.email}"),
          SizedBox(height: 24),
          AppButton(text: "SignOut", onPressed: handleSignOut),
        ],
      ),
    );
  }
}
