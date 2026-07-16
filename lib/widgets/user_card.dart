import 'package:flutter/material.dart';
import '../model/user_model.dart';
class UserCard extends StatelessWidget {
  final User user;
  final VoidCallback onTap;
  UserCard({
    super.key,
    required this.user,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return Card(child: ListTile(onTap: onTap,
      leading: CircleAvatar(),
      title: Text("${user.firstName} ${user.lastName}",),
       subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Text(user.email),
           Text(user.phone),
           Text(user.company),
            Text(user.department),
          ],
        ),
      ),
    );
  }
}