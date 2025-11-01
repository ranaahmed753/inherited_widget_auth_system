import 'package:inherited_widget/models/user_model.dart';

class AuthService {
  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;
  Future<UserModel?> signIn(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = UserModel(email: email, password: password);
    return _currentUser;
  }

  Future<UserModel?> signUp(String id, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = UserModel(id: id, email: email, password: password);
    return _currentUser;
  }

  Future<void> signOut() async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = null;
  }
}
