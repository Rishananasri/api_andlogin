import 'package:flutter/material.dart';
import 'package:task_manager/model.dart';
import 'package:task_manager/service.dart';

class Controller extends ChangeNotifier {
  final Service service = Service();

  modelclass? profile;
  bool isLoading = false;

  Future<bool> fetch(String email, String password) async {
    isLoading = true;
    final token = await service.login(email, password);

    if (token != null) {
      profile = await service.getprofile(token);
      isLoading = false;
      notifyListeners();
    }
    return true;
  }
}
