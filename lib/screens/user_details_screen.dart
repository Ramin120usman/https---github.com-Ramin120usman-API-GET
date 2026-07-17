import 'package:flutter/material.dart';
import '../model/user_model.dart';
class UserDetailScreen extends StatelessWidget {
final User user;
  UserDetailScreen({
    super.key,
    required this.user,
  });
  @override
  Widget build(BuildContext context) {
  return Scaffold(appBar: AppBar(title:Text("${user.firstName} ${user.lastName}"),),
   body:Padding(padding:EdgeInsets.all(16),
   child:Column(crossAxisAlignment: CrossAxisAlignment.start,
   children: [
  Text("First Name:${user.firstName}"),
  SizedBox(height:10),
  Text("Last Name:${user.lastName}"),
  SizedBox(height:10),
  Text("Email: ${user.email}"),
  SizedBox(height:10),
  Text("Phone: ${user.phone}"),
  SizedBox(height:10),
  Text("Company:${user.company}"),
  SizedBox(height:10),
  Text("Department:${user.department}"),
  ],
 ),
),
 );
}
}