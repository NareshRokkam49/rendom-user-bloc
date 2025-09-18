import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../model/user_model.dart';
import '../screens/employee_detail_screen.dart';

class EmployeeList extends StatelessWidget {
  final List<UserModel> employees;
  const EmployeeList({super.key, required this.employees});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: employees.length,
      itemBuilder: (context, index) {
        final emp = employees[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: CachedNetworkImageProvider(emp.imageUrl),
            ),
            title: Text(emp.fullName),
            subtitle: Text(emp.phone),
            trailing: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EmployeeDetailScreen(employee: emp),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "View Details",
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          ),
        );
      },
    );
  }
}
