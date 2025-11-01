import 'package:flutter/material.dart';
import 'package:inherited_widget/routes/app_routes.dart';
import 'package:inherited_widget/states/auth_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthProvider(
      child: MaterialApp(
        title: "Inherited Auth App",
        theme: ThemeData(primarySwatch: Colors.teal),
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
