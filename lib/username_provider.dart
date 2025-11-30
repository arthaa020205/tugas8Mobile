import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UsernameProvider extends ChangeNotifier {
  String _username = "";
  String get username => _username;

  static const String _unamekey = 'username_key';

  UsernameProvider() {
    _loadUsername();
  }

  void _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString(_unamekey) ?? "";
    notifyListeners();
  }

  void saveUsername(String name) async {
    _username = name;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_unamekey, name);
  }
}
