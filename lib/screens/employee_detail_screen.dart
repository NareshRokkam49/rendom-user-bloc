import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../model/user_model.dart';

class EmployeeDetailScreen extends StatelessWidget {
  final UserModel employee;

  const EmployeeDetailScreen({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(employee.fullName)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: CachedNetworkImageProvider(employee.imageUrl),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Name: ${employee.fullName}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Gender: ${employee.gender}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Phone: ${employee.phone}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Email: ${employee.email}",
              style: const TextStyle(fontSize: 18),
            ),
            Text("DOB: ${employee.dob}", style: const TextStyle(fontSize: 18)),
            Text(
              "City: ${employee.city}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Country: ${employee.country}",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
