import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/user_details_screen.dart';
import 'package:provider/provider.dart';
import '../provider/user_provider.dart';
import '../widgets/user_card.dart';
class UserListScreen extends StatefulWidget {
  UserListScreen({super.key});
  @override
  State<UserListScreen>createState()=>_UserListScreenState();
}
class _UserListScreenState extends State<UserListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<UserProvider>().getUsers();
    });
  }
  @override
  Widget build(BuildContext context) {
    final provider=context.watch<UserProvider>();
    return Scaffold(
      appBar:AppBar(title: Text("User"),),
      body:RefreshIndicator(onRefresh:()async{await provider.getUsers();
        },
        child:Column(
        children:[Padding(padding: EdgeInsets.all(10),
     child:TextField(decoration:InputDecoration(hintText:"Search",
   border:OutlineInputBorder(),),         
    onChanged:(value){provider.searchUser(value);
    },
   ),
    ),
  Expanded(child:Builder(
    builder:(_){if(provider.isLoading) {
     return Center(
     child:CircularProgressIndicator(),
     );
     }
    if(provider.errorMessage.isNotEmpty) {
     return Center(
  child:Text(provider.errorMessage),
 );
    }
   if(provider.users.isEmpty) {
   return Center(child:Text("No Founded"),
     );
      }
  return ListView.builder(
  itemCount:provider.users.length,
  itemBuilder:(context,index) {
  final user=provider.users[index];
   return UserCard(user:user,onTap:(){Navigator.push(context, MaterialPageRoute(builder: (_)=>UserDetailScreen(user: user)));},
    );
           },
        );
        },
        ),
     ),
   ],
    ),
 ),
 );
 }
}