import 'dart:async';
import 'package:flutter/material.dart';
import '../model/user_model.dart';
import '../service/user_service.dart';

class UserProvider extends ChangeNotifier {
  UserService service = UserService();
  List<User> users = [];
  bool isLoading = false;
  String errorMessage = "";
  Timer? debounce;
  Future<void> getUsers() async {
  try {
    isLoading = true;
      errorMessage = "";
      notifyListeners();
      users = await service.getUsers();
    } catch (e) {
    errorMessage = "error";
    }
    isLoading = false;
    notifyListeners();
  }
  void searchUser(String text) {
    if (debounce?.isActive ?? false) {
      debounce!.cancel();
    }
    debounce = Timer(
     Duration(milliseconds: 500),() async {
      try {
      isLoading = true;
        notifyListeners();
         users = await service.searchUsers(text);
        } catch (e) {
        errorMessage = "Failed";
        }
        isLoading = false;
        notifyListeners();
      },
    );
  }
}