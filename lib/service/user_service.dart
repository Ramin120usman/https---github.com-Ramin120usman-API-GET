import 'package:dio/dio.dart';
import '../model/user_model.dart';
class UserService {
  final Dio dio = Dio();
  Future<List<User>> getUsers() async {final response = await dio.get("https://dummyjson.com/users",);
    List users = response.data["users"];
    return users.map((e) => User.fromJson(e)).toList();
  }
  Future<List<User>> searchUsers(
    String query,
  ) async {
    final response = await dio.get("https://dummyjson.com/users/search?q=$query",);
    List users = response.data["users"];
    return users.map((e) => User.fromJson(e)).toList();
  }
}