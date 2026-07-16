import 'package:dio/dio.dart';
import '../model/model.dart';

class EmployeeService {
  final Dio dio = Dio();
  Future<List<Employee>> getEmployees() async {
    final response = await dio.get("https://dummyjson.com/users",
    );
    List users = response.data["users"];
    return users.map((e) => Employee.fromJson(e)).toList();
  }
  Future<List<Employee>> searchEmployees(
  String query,
  ) async { final response = await dio.get("https://dummyjson.com/users/search?q=$query",
    );
    List users = response.data["users"];
    return users.map((e) => Employee.fromJson(e)).toList();
  }
}