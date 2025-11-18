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
          onPrimary: Color(0XFFcdb4db),
          secondary: Color(0XFFcdb4db), 
          onSecondary: Color(0XFF1e1e2e),
          tertiary: Color(0XFFb5ead7),
          onTertiary: Color(0XFF1e1e2e),
          primaryContainer: Color(0XFFffdac1),
          onPrimaryContainer: Color(0XFF1e1e2e),
          secondaryContainer: Color(0XFFe2c1f0),
          onSecondaryContainer: Color(0XFF1e1e2e),
          tertiaryContainer: Color(0XFFd1fae5),
          onTertiaryContainer: Color(0XFF1e1e2e),
          error: Color(0XFFf38ba8),
          onError: Color(0XFF1e1e2e),
          errorContainer: Color(0XFF8c1d30),
          onErrorContainer: Color(0XFFf38ba8),
          surface: Color(0XFF1e1e2e),
          surfaceDim: Color(0XFF16161a),
          surfaceBright: Color(0XFF2a2a33),
          surfaceContainerLowest: Color(0XFF121216),
          surfaceContainerLow: Color(0XFF16161a),
          surfaceContainer: Color(0XFF1e1e2e),
          surfaceContainerHigh: Color(0XFF2a2a33),
          surfaceContainerHighest: Color(0XFF3e3e46),
          onSurface: Color(0XFFe4e4e6),
          onSurfaceVariant: Color(0XFFc4c4c6),
          outline: Color(0XFFc4c4c6),
          outlineVariant: Color(0XFF44444f),
          inverseSurface: Color(0XFFe4e4e6),
          onInverseSurface: Color(0XFF1e1e2e),
          inversePrimary: Color(0XFFffb4a4),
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

