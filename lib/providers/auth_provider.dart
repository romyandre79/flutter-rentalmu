import 'package:flutter/foundation.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _redirectUrl;

  User? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  String? get redirectUrl => _redirectUrl;

  void setRedirectUrl(String? url) {
    _redirectUrl = url;
  }

  String? getAndClearRedirectUrl() {
    final url = _redirectUrl;
    _redirectUrl = null;
    return url;
  }

  // Demo login for customers
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 800));

    // Demo user credentials
    if (email == 'user@demo.com' && password == 'demo123') {
      _user = User(
        id: 'user-1',
        email: 'user@demo.com',
        fullName: 'John Customer',
        phone: '+62 812 3456 7890',
        role: UserRole.customer,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  // Demo registration
  Future<bool> register({
    required String email,
    required String fullName,
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 800));

    _user = User(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      fullName: fullName,
      phone: phone,
      role: UserRole.customer,
    );

    _isLoading = false;
    notifyListeners();
    return true;
  }

  void logout() {
    _user = null;
    _redirectUrl = null;
    notifyListeners();
  }

  void updateProfile({
    String? fullName,
    String? phone,
    String? avatar,
  }) {
    if (_user != null) {
      _user = _user!.copyWith(
        fullName: fullName ?? _user!.fullName,
        phone: phone ?? _user!.phone,
        avatar: avatar ?? _user!.avatar,
      );
      notifyListeners();
    }
  }
}
