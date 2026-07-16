import 'package:flutter/material.dart';
import '../model/model.dart';
class EmployeeCard extends StatelessWidget {
  final Employee employee;
  final VoidCallback onTap;
 EmployeeCard({
   super.key,
   required this.employee,
 required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return Card(child: ListTile(
        onTap: onTap,leading: CircleAvatar(),
        title: Text("${employee.firstName} ${employee.lastName}",
        ),
        subtitle: Column(
        crossAxisAlignment:CrossAxisAlignment.start,
          children: [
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