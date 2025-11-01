import 'package:flutter/cupertino.dart';
import 'package:inherited_widget/models/user_model.dart';
import 'package:inherited_widget/services/auth_service.dart';

class AuthInheritedWidget extends InheritedWidget {
  final AuthService authService;
  final UserModel? user;
  final Function(String email, String password) onSignIn;
  final Function(String id, String email, String password) onSignUp;
  final Function() onSignOut;

  const AuthInheritedWidget({
    required super.child,
    required this.authService,
    required this.user,
    required this.onSignIn,
    required this.onSignUp,
    required this.onSignOut,
  });

  static AuthInheritedWidget of(BuildContext context) {
    final AuthInheritedWidget? result =
        context.dependOnInheritedWidgetOfExactType<AuthInheritedWidget>();
    assert(result != null, 'No AuthInheritedWidget found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(AuthInheritedWidget oldWidget) {
    return oldWidget.user != user;
  }
}
