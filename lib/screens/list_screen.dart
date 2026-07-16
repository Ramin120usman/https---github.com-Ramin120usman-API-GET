import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/provider.dart';
import '../widgets/card.dart';
class EmployeeListScreen extends StatefulWidget {
   EmployeeListScreen({super.key});
 @override
   State<EmployeeListScreen> createState() => _EmployeeListScreenState();  
}
class _EmployeeListScreenState
   extends State<EmployeeListScreen> {
  @override
  void initState() {
  super.initState();
    Future.microtask(() {
      context.read<EmployeeProvider>().getEmployees();
    });
  }
  @override
  Widget build(BuildContext context) {
  final provider =context.watch<EmployeeProvider>();
    return Scaffold(
    appBar: AppBar(title:  Text("Employe"),
      ),
      body: RefreshIndicator(onRefresh: () async {await provider.getEmployees();
        },
        child: Column(
        children: [Padding(padding: EdgeInsets.all(10),
          child: TextField(decoration: InputDecoration(
            hintText:
                "Search",
              border: OutlineInputBorder(),
                ),
                onChanged: (value) {provider.searchEmployee(value,
                  );
                },
              ),
            ),
            Expanded(
              child: Builder( builder: (_) {if (provider.isLoading) {
              return  Center(child:CircularProgressIndicator(),
                    );
                  }
                if (provider.errorMessage.isNotEmpty) {
                    return Center(child: Text(provider.errorMessage,
                      ),
                    );
                  }
                  if (provider.employees.isEmpty) {
                    return  Center(child: Text(
                        "No Found",
                      ),
                    );
                  }
                  return ListView.builder(itemCount:provider.employees.length,
                    itemBuilder:(context, index) {final employee =provider.employees[index];
                      return EmployeeCard(employee: employee,onTap: () {},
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