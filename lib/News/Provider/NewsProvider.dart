import 'package:flutter/material.dart';
import 'package:revision_b/News/Models/NewsModel.dart';
import 'package:revision_b/News/Services/NewsServices.dart';

class Newsprovider extends ChangeNotifier {
  Newsmodel? newsModel;

  Future fetchNews({required String category}) async {
    newsModel = await Newsservices.getNews(
      'us',
      category,
      '5f7331b47cec4f63b05ddd2852116fb8',
    );
    notifyListeners();
  }
}
