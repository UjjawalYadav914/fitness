import 'package:flutter/material.dart';
import 'package:my_fitness/const/colors.dart' show AppColor;

import '../model/user_model.dart';

class ProfileHeader extends StatelessWidget {
  final UserModel user;
  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 45,
          backgroundColor: AppColor.primaryRed.withOpacity(0.1),
          backgroundImage:
              user.image.isNotEmpty ? NetworkImage(user.image) : null,
          child: user.image.isEmpty ? const Icon(Icons.person, size: 40) : null,
        ),
        const SizedBox(height: 10),
        Text(
          user.name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(user.email, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
