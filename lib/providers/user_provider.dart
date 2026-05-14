import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  String _name = '';
  String _email = '';
  String _phone = '';

  UserProvider() {
    loadUser();
  }

  String get name => _name;
  String get email => _email;
  String get phone => _phone;

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString('user_name') ?? '';
    _email = prefs.getString('user_email') ?? '';
    _phone = prefs.getString('user_phone') ?? '';
    notifyListeners();
  }

  Future<void> saveUser({required String name, required String email, required String phone}) async {
    _name = name;
    _email = email;
    _phone = phone;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', name);
    await prefs.setString('user_email', email);
    await prefs.setString('user_phone', phone);
    notifyListeners();
  }

  bool get isComplete => _name.trim().isNotEmpty && _phone.trim().isNotEmpty;
}