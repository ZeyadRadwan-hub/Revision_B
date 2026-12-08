import 'package:dio/dio.dart';
import 'package:revision_b/Library/Models/BookModel.dart';

class Bookservices {
  static Dio dio = Dio();

  static Future<List<Bookmodel>> getBooks() async {
    Response response = await dio.get(
      'https://librarysystemflutterteam.runasp.net/api/Book/GetBooks',
    );
    List<dynamic> data = response.data;
    return data.map((book) => Bookmodel.fromJson(book)).toList();
  }

  static Future<Bookmodel?> searchBook({required String Bookname}) async {
    Response response = await dio.get(
      'https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName',
      queryParameters: {'Bookname': Bookname},
    );
    if (response.data == null || response.data.isEmpty) {
      return null;
    } else {
      return Bookmodel.fromJson(response.data[0]);
    }
  }
}
