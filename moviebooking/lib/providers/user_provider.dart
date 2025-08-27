import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  String? _name;
  String? _email;
  String? _phone;

  String? get name => _name;
  String? get email => _email;
  String? get phone => _phone;

  bool get isLoggedIn => _email != null && _email!.isNotEmpty;

  void setUser({required String name, required String email, required String phone}) {
    _name = name.trim();
    _email = email.trim();
    _phone = phone.trim();
    notifyListeners();
  }

  void clear() {
    _name = null;
    _email = null;
    _phone = null;
    notifyListeners();
  }
}


