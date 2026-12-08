import 'package:dio/dio.dart';
import 'package:revision_b/News/Models/NewsModel.dart';

class Newsservices {
  static Dio dio = Dio();

  static Future<Newsmodel> getNews(
    String country,
    String category,
    String apiKey,
  ) async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines',
      queryParameters: {
        'country': country,
        'category': category,
        'apiKey': apiKey,
      },
    );
    return Newsmodel.fromJson(response.data);
  }
}
