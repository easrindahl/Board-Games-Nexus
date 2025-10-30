/*import 'package:flutter/material.dart';
>>>>>>> origin
import 'package:team4_group_project/auth/auth_gate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:team4_group_project/views/create_event_view.dart';
import 'navigation_shell.dart';
import 'package:team4_group_project/views/settings_view.dart';
import 'package:team4_group_project/views/user_home_view.dart';
import 'package:team4_group_project/views/user_profile_view.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: appProviders,
      child: const MyApp(),
    ),
  );

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'calenderView.dart';
void main() async {
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
runApp(const MyApp());
*/

import 'package:flutter/material.dart';
import 'package:team4_group_project/views/calendarView.dart';

import 'package:provider/provider.dart';

import 'package:team4_group_project/views/test_view_route.dart';
import 'package:team4_group_project/views/test_view_1.dart';
import 'package:team4_group_project/views/test_view_2.dart';

import 'package:team4_group_project/providers/test_provider_1.dart';
import 'package:team4_group_project/providers/test_provider_2.dart';


void main() {
   runApp(

    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => test_provider_1()),
        ChangeNotifierProvider(create: (context) => test_provider_2()),
      ],
      child: const MyApp(),
    ),
  ); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'home',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const test_view_route(),
        '/test_view_1': (context) => const test_view_1(title: 'test view 1'),
        '/test_view_2': (context) => const test_view_2(title: 'test view 2'),
        '/calendar': (context) => const CalendarView(title: 'Calendar'),
        '/event': (context) => const CalendarView(title: 'Event'),
      },
    );
  }
} 
    
/*
      routes: {
        '/createEvent': (context) => const CreateEventView(),
        '/settings': (context) => const SettingsView(),
      },
      home: AuthGate(clientId: '', signedIn: const NavigationShell()),
    );
  }
}

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const UserHomeView();
  }
}


//see profile data for debugging lol
class UserProfileSection extends StatelessWidget {
  const UserProfileSection({super.key});

  @override
  Widget build(BuildContext context) => const UserProfileSectionView();
}
*/