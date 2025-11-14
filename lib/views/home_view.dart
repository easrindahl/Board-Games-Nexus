import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/viewmodels/home_viewmodel.dart';

/// UI moved into a `views/` file to match the sample structure.
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      // non-blocking init hook on the HomeViewModel
      context.read<HomeViewModel>().init();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // delegate sign-out to viewmodel
              context.read<HomeViewModel>().signOut();
            },
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading)
            return const Center(child: CircularProgressIndicator());
          if (vm.error != null)
            return Center(child: Text('Error: ${vm.error}'));
          if (vm.eventsFromToday.isEmpty)
            return const Center(child: Text('No events available.'));
          return Expanded(
            child: ListView.builder(
              itemCount: vm.eventsFromToday.length,
              itemBuilder: (context, index) {
                final event = vm.eventsFromToday[index];
                final timeStr = event['EventDateAndTime'] ?? '';

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 3,
                  child: ListTile(
                    title: Text(event['Title'] ?? 'Untitled Event'),
                    subtitle: Text(
                      '${event['Description'] ?? ''}\n'
                      '${event['EventLocation'] ?? ''}\n'
                      '$timeStr',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
          );
        },
      ),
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
