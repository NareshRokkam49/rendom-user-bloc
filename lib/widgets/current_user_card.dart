import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../model/user_model.dart';

class CurrentUserCard extends StatelessWidget {
  final UserModel user;
  final double height;

  const CurrentUserCard({super.key, required this.user, required this.height});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          CachedNetworkImage(
            imageUrl: user.imageUrl,
            height: height * 0.25,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              user.fullName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            user.phone,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
