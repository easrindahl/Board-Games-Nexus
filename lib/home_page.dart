import 'package:flutter/material.dart';
import 'package:team4_group_project/create_event_page.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/viewmodels/home_viewmodel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // delegate sign-out to the ViewModel
              context.read<HomeViewModel>().signOut();
            },
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: const Center(child: Text('Home Page Content')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/createEvent');
        },
        tooltip: 'Create Event',
        child: const Icon(Icons.add),
      ),
    );
  }
}
