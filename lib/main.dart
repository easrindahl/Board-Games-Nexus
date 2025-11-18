import 'package:flutter/material.dart';
import 'package:team4_group_project/auth/auth_gate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:team4_group_project/firebase_options.dart';
import 'package:team4_group_project/views/create_event_view.dart';
import '../navigation_shell.dart';
import 'package:team4_group_project/views/settings_view.dart';
import 'package:team4_group_project/views/user_home_view.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MultiProvider(providers: appProviders, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.dark, 
          primary: Color(0XFFffb4a4),
          //cutoff
          onPrimary: Color(0XFF561f13),
          secondary: Color(0XFFe7bdb4), 
          onSecondary: Color(0XFF442a24),
          tertiary: Color(0XFFffb878),
          onTertiary: Color(0XFF4c2700),
          primaryContainer: Color(0XFF733427),
          onPrimaryContainer: Color(0XFFffdad3),
          secondaryContainer: Color(0XFF5d3f39),
          onSecondaryContainer: Color(0XFFffdad3),
          tertiaryContainer: Color(0XFF6b3b03),
          onTertiaryContainer: Color(0XFFffdcc1),
          error: Color(0XFFffb4ab),
          onError: Color(0XFF690005),
          errorContainer: Color(0XFF93000a),
          onErrorContainer: Color(0XFFffdad6),
          surface: Color(0XFF1a1110),
          surfaceDim: Color(0XFF1a1110),
          surfaceBright: Color(0XFF423735),
          surfaceContainerLowest: Color(0XFF140c0b),
          surfaceContainerLow: Color(0XFF231918),
          surfaceContainer: Color(0XFF271d1c),
          surfaceContainerHigh: Color(0XFF322826),
          surfaceContainerHighest: Color(0XFF3d3230),
          onSurface: Color(0XFFf1dfdb),
          onSurfaceVariant: Color(0XFFd8c2bd),
          outline: Color(0XFFa08c88),
          outlineVariant: Color(0XFF534340),
          inverseSurface: Color(0XFFf1dfdb),
          onInverseSurface: Color(0XFF392e2c),
          inversePrimary: Color(0XFF904b3c),
          scrim: Color(0XFF000000),
          shadow: Color(0XFF000000),
          ),
        useMaterial3: true,
      ),
      routes: {
        '/createEvent': (context) => const CreateEventView(title: 'Create Event'),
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

