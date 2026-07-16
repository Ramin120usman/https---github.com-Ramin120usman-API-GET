import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/list_screen.dart';
import 'package:provider/provider.dart';
import 'provider/provider.dart';
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => EmployeeProvider(),
      child:  MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
      home: EmployeeListScreen(),
    );
  }
}