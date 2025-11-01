import 'package:flutter/material.dart';
import 'package:inherited_widget/core/widgets/app_button.dart';
import 'package:inherited_widget/routes/app_routes.dart';
import 'package:inherited_widget/states/auth_inherited_widget.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final auth = AuthInheritedWidget.of(context);
    handleSignIn() async {
      final user = await auth.onSignIn(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      if (user != null) {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text("SignIn")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            SizedBox(height: 16),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            AppButton(text: "SignIn", onPressed: handleSignIn),
            SizedBox(height: 24),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.signUp),
              child: const Text("Don't have an account? Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}
