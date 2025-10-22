import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Backend/providers/auth_provider.dart';

class AccountPage extends StatelessWidget {
  final String? title;
  const AccountPage({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //shows different title if not null
        title: Text(title ?? 'Account'),
        actions: [
          IconButton(
            // option to sign out on account page
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout_sharp),
            onPressed: () async {
              // go to login route after signout
              final auth = Provider.of<AuthStateProvider>(context, listen: false);
              await auth.signOut();
              if (context.mounted) {
                Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
              }
            },
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'Account Page (placeholder)',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
