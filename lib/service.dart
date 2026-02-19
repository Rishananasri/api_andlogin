import 'package:dio/dio.dart';
import 'package:task_manager/model.dart';

class Service {
  final Dio dio = Dio(
    BaseOptions(baseUrl: "https://api.escuelajs.co/api/v1/auth"),
  );

  Future<String?> login(String email, String password) async {
    final resp = await dio.post(
      "/login",
      data: {"email": email, "password": password},
    );

    if (resp.statusCode == 201) {
      return resp.data['access_token'];
    }
    return null;
  }

  Future<modelclass?> getprofile(String token) async {
    final respon = await dio.get(
      "/profile",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    if (respon.statusCode == 200) {
      return modelclass.fromJson(respon.data);
    }

    return null;
  }
}
