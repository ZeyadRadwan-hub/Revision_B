import 'package:flutter/material.dart';
import 'package:revision_b/Random_Users/Models/RandomUsersModel.dart';
import 'package:revision_b/Random_Users/Services/RandomUserServices.dart';

class Randomusersprovider extends ChangeNotifier {
  Randomusersmodel? randomUsersModel;

  Future fetchUsers() async {
    randomUsersModel = await Randomuserservices.getUsers();
    notifyListeners();
  }
}
