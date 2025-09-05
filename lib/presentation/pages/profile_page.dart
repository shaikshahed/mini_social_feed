import 'package:flutter/material.dart';
import '../../domain/entities/user.dart';

class ProfilePage extends StatelessWidget {
  final UserEntity user;
  const ProfilePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('@${user.username}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 36, backgroundImage: NetworkImage(user.avatarUrl)),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name, style: Theme.of(context).textTheme.titleLarge),
                    Text('@${user.username}', style: Theme.of(context).textTheme.bodyMedium),
                  ],
                )
              ],
            ),
            const SizedBox(height: 24),
            Text('Bio', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('This is a sample user profile. Tap Back to return to feed.'),
          ],
        ),
      ),
    );
  }
}
