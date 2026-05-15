import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/servises/user_service.dart';

class UserProovider extends ChangeNotifier {
  Users? users;

  Future<void> getUsers() async {
    users = await UserService.getUsers();
    notifyListeners();
  }
}
