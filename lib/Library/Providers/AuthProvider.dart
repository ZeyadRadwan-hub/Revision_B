import 'package:flutter/material.dart';
import 'package:revision_b/Library/Models/AuthModel.dart';
import 'package:revision_b/Library/Services/AuthServices.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? registerModel;
  Authmodel? loginModel;
  Future registerReq({required String email, required String password}) async {
    registerModel = await Authservices.register(
      email: email,
      password: password,
    );
    notifyListeners();
  }

  Future loginReq({required String email, required String password}) async {
    loginModel = await Authservices.login(email: email, password: password);
    notifyListeners();
  }
}
