import 'package:flutter/material.dart';
import '../model/model.dart';
class EmployeeDetailScreen extends StatelessWidget {
  final Employee employee;
   EmployeeDetailScreen({
    super.key,
    required this.employee,
  });
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(title: Text(employee.firstName),
    ),
  body: SingleChildScrollView(
       padding:  EdgeInsets.all(16),
        child: Column(
          children: [Text("${employee.firstName} ${employee.lastName}",
            ),
         SizedBox(height: 20),
          Text(employee.email),
           Text(employee.phone),
           Text(employee.company),
           Text(employee.department),
          ],
        ),
      ),
    );
  }
}