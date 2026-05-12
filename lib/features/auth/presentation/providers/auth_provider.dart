import 'package:flutter/foundation.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthProvider with ChangeNotifier {
  final AuthRepository _authRepository;

  AuthProvider({required AuthRepository authRepository})
      : _authRepository = authRepository;

  UserEntity? _user;
  UserEntity? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool get isAuthenticated => _user != null;

  Future<void> checkAuthState() async {
    _isLoading = true;
    notifyListeners();

    final result = await _authRepository.getCurrentUser();
    result.fold(
      (failure) => _user = null,
      (user) => _user = user,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _authRepository.login(email, password);
    bool success = false;

    result.fold(
      (failure) {
        _error = failure.message;
        success = false;
      },
      (user) {
        _user = user;
        _error = null;
        success = true;
      },
    );

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<bool> signup(String email, String password, String name, {String? profileImageUrl}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _authRepository.signup(email, password, name,
        profileImageUrl: profileImageUrl);
    bool success = false;

    result.fold(
      (failure) {
        _error = failure.message;
        success = false;
      },
      (user) {
        _user = user;
        _error = null;
        success = true;
      },
    );

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<bool> resetPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _authRepository.resetPassword(email);
    bool success = false;

    result.fold(
      (failure) {
        _error = failure.message;
        success = false;
      },
      (_) {
        _error = null;
        success = true;
      },
    );

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<void> logout() async {
    await _authRepository.logout();
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
