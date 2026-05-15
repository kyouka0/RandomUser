import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/auth_model.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> login(String email, String password) async {
    try {
      Response response = await dio.post(
        'https://elsewedyteam.runasp.net/api/Login/CheckUser',
        data: {"email": email, "password": password},
      );
      return AuthModel.fromJosn(response.data);
    } on DioException catch (error) {
      throw Exception(error.message);
    } catch (othererror) {
      throw Exception(othererror);
    }
  }

  static Future<AuthModel> signup(
    String email,
    String password,
    String name,
    String phone,
  ) async {
    try {
      Response response = await dio.post(
        'https://elsewedyteam.runasp.net/api/Register/AddUser',
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phone": phone,
        },
      );
      return AuthModel.fromJosn(response.data);
    } on DioException catch (error) {
      throw Exception(error.message);
    } catch (othererror) {
      throw Exception(othererror);
    }
  }
}
