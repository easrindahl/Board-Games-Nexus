import 'package:flutter/material.dart';
import 'package:team4_group_project/models/user_model.dart';
import 'package:team4_group_project/services/user_service.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
            tooltip: 'Account Settings',
          ),
        ],
      ),
      body: StreamBuilder<UserModel?>(
        stream: UserService.currentUser,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('No user data available'));
          }

          final user = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: user.photoUrl.isNotEmpty
                        ? NetworkImage(user.photoUrl)
                        : null,
                    child: user.photoUrl.isEmpty
                        ? Text(
                            user.name.isNotEmpty
                                ? user.name[0].toUpperCase()
                                : 'U',
                            style: const TextStyle(fontSize: 32),
                          )
                        : null,
                  ),
                ),
                //const SizedBox(height: 24),
                Text(
                  'Name: ${user.name}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                //const SizedBox(height: 18),
                Text(
                'Email: ${user.email}',
                style: Theme.of(context).textTheme.titleMedium,
                ),
                if (user.phone.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(
                    'Phone: ${user.phone}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
                if (user.bio.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Bio: ${user.bio}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],

                if (user.tools != null && user.tools!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Tools:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    children: user.tools!.map((tool) => Chip(label: Text(tool))).toList(),
                  ),
                ],
                if (user.games != null && user.games!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Games:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    children: user.games!.map((game) => Chip(label: Text(game))).toList(),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
