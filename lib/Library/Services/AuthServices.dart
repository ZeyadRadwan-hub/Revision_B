import 'package:dio/dio.dart';
import 'package:revision_b/Library/Models/AuthModel.dart';

class Authservices {
  static Dio dio = Dio();

  static Future<Authmodel> register({
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      'https://librarysystemflutterteam.runasp.net/api/Registration/SignUp',
      data: {'email': email, 'password': password},
    );
    return Authmodel.fromJson(response.data);
  }

  static Future<Authmodel> login({
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      'https://librarysystemflutterteam.runasp.net/api/Registration/SignIn',
      data: {'email': email, 'password': password},
    );
    return Authmodel.fromJson(response.data);
  }
}
