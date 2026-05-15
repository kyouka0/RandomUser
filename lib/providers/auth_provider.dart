import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/auth_model.dart';
import 'package:flutter_application_1/servises/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;
  Future<void> login(String email, String password) async {
    model = await AuthService.login(email, password);
  }

  Future<void> signup(
    String name,
    String email,
    String password,
    String phone,
  ) async {
    model = await AuthService.signup(email, password, name, phone);
  }
}
