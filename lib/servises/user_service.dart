import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/user_model.dart';

class UserService {
  static Dio dio = Dio();
  static Future<Users> getUsers() async {
    try {
      Response response = await dio.get(
        "https://randomuser.me/api/?results=50",
      );
      return Users.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error.message);
    } catch (ithererror) {
      throw Exception(ithererror);
    }
  }
}
