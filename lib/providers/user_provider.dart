import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show ChangeNotifier;
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  String _name = 'Usuario Aura';
  String _email = 'usuario@aura.com';
  bool _isPremium = false;

  String get name => _name;
  String get email => _email;
  bool get isPremium => _isPremium;

  UserProvider() {
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString('user_name') ?? 'Usuario Aura';
    _email = prefs.getString('user_email') ?? 'usuario@aura.com';
    _isPremium = prefs.getBool('is_premium') ?? false;
    notifyListeners();
  }

  Future<void> updateProfile(String name, String email) async {
    _name = name;
    _email = email;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', name);
    await prefs.setString('user_email', email);
    notifyListeners();
  }

  Future<void> activatePremium(String email) async {
    _isPremium = true;
    _email = email;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_premium', true);
    await prefs.setString('user_email', email);
    notifyListeners();
  }
}
