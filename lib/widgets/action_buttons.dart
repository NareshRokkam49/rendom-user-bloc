import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onFetch;
  final VoidCallback onAdd;

  const ActionButtons({super.key, required this.onFetch, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
          onPressed: onFetch,
          child: const Text(
            "Fetch Random User",
            style: TextStyle(color: Colors.white),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
          onPressed: onAdd,
          child: const Text(
            "Add as Employee",
            style: TextStyle(color: Colors.teal),
          ),
        ),
      ],
    );
  }
}
