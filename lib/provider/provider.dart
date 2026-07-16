import 'dart:async';
import 'package:flutter/material.dart';
import '../model/model.dart';
import '../service/service.dart'; class EmployeeProvider extends ChangeNotifier {
 EmployeeService service = EmployeeService();
 List<Employee> employees = [];
   bool isLoading = false;
  String errorMessage = "";
  Timer? debounce;
  Future<void> getEmployees() async {
  try {
   isLoading = true;
   errorMessage = "";
   notifyListeners();

     employees = await service.getEmployees();
  }catch (e) {
    errorMessage = "error";
  }
   isLoading = false;
  notifyListeners();
  }
  void searchEmployee(String text) {
  if (debounce?.isActive ?? false) {
     debounce!.cancel();
    }
    debounce = Timer( Duration(milliseconds: 500),() async {
    try {
      isLoading = true;
       notifyListeners();
       employees = await service.searchEmployees(text);
      }catch (e) {
      errorMessage = "Failed";
      }
     isLoading = false;
     notifyListeners();
      },
    );
  }
}