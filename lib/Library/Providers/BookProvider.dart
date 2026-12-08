import 'package:flutter/material.dart';
import 'package:revision_b/Library/Models/BookModel.dart';
import 'package:revision_b/Library/Services/BookServices.dart';

class Bookprovider extends ChangeNotifier {
  List<Bookmodel>? bookmodel;
  Bookmodel? searchmodel;

  Future fetchBooks() async {
    bookmodel = await Bookservices.getBooks();
    notifyListeners();
  }

  Future GetBookByName({required String Bookname}) async {
    searchmodel = await Bookservices.searchBook(Bookname: Bookname);
    notifyListeners();
  }
}
