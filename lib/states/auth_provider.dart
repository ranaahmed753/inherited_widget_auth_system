import 'package:flutter/material.dart';
import 'package:inherited_widget/models/user_model.dart';
import 'package:inherited_widget/services/auth_service.dart';
import 'package:inherited_widget/states/auth_inherited_widget.dart';

class AuthProvider extends StatefulWidget {
  final Widget child;
  const AuthProvider({super.key, required this.child});

  @override
  State<AuthProvider> createState() => _AuthProviderState();
}

class _AuthProviderState extends State<AuthProvider> {
  final AuthService _authService = AuthService();
  UserModel? _user;
  Future<UserModel?> signIn(String email, String password) async {
    final user = await _authService.signIn(email, password);
    setState(() => _user = user);
    return _user;
  }

  Future<UserModel?> signUp(String id, String email, String password) async {
    final user = await _authService.signUp(id, email, password);
    setState(() => _user = user);
    return _user;
  }

  Future<void> signOut() async {
    _authService.signOut();
    setState(() => _user = null);
  }

  @override
  Widget build(BuildContext context) {
    return AuthInheritedWidget(
      authService: _authService,
      user: _user,
      onSignIn: signIn,
      onSignUp: signUp,
      onSignOut: signOut,
      child: widget.child,
    );
  }
}
