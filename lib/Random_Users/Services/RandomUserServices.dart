import 'package:dio/dio.dart';
import 'package:revision_b/Random_Users/Models/RandomUsersModel.dart';

class Randomuserservices {
  static Dio dio = Dio();

  static Future<Randomusersmodel> getUsers() async {
    Response response = await dio.get('https://randomuser.me/api/?results=20');
    return Randomusersmodel.fromJson(response.data);
  }
}
