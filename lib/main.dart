import 'package:flutter/material.dart';
import 'package:team4_group_project/Backend/auth_gate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'pages/home_page.dart';
import 'pages/calendar_page.dart';
import 'pages/account_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'Backend/providers/auth_provider.dart';
import 'Backend/providers/app_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Force signout when app launches (don't want it to remember previous user)
  // Wait for the initial auth state to be emitted so any restored user can be signed out
  //! this doesn't work for some reason when I close the app before disconnecting 
  //! from terminal
  await FirebaseAuth.instance.authStateChanges().first;
  await FirebaseAuth.instance.signOut();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // registers with multiProvider so they can be accessed anywhere 
        // in the widget tree
        ChangeNotifierProvider(create: (_) => AuthStateProvider()),
        ChangeNotifierProvider(create: (_) => AppModel()),
      ],
      child: MaterialApp(
        title: 'Flutter App Placeholder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        // authGate should be the home page 
        '/login': (context) => const AuthGate(clientId: '', signedIn: NavigationShell()),
        '/app': (context) => const NavigationShell(),
        '/home': (context) => const HomePage(),
        '/calendar': (context) => const CalendarPage(),
        '/account': (context) => const AccountPage(),
        //'/settings': (context) => const SettingsPage(),

      },
      // main page launcher is protected by AuthGate which forces login
        // Wrap the home in AuthGate which will show the sign-in screen when needed
        home: const AuthGate(
        clientId: '',
        signedIn: NavigationShell(),
      ),
      ),
    );
  }
}

class NavigationShell extends StatefulWidget {
  const NavigationShell({super.key});

  @override
  State<NavigationShell> createState() => _NavigationShellState();
}

class _NavigationShellState extends State<NavigationShell> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    CalendarPage(),
    AccountPage(),
    //SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Team4 App'),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

