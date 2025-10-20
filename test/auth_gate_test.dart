import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:team4_group_project/firebase_options.dart';
import 'package:team4_group_project/Backend/auth_gate.dart'; // AuthService

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AuthService authService;

  group('AuthService Tests', () {
    setUpAll(() async {
      print("Initializing Firebase for tests...");

      // Initialize Firebase first
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Then connect to emulator
      await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);

      authService = AuthService();
    });

    test('Sign Up with valid email and password', () async {
      final user = await authService.signUp('bruh@bruh.com', 'password123');
      expect(user, isNotNull);
      expect(user?.email, 'bruh@bruh.com');
    });

    test('Sign In with valid email and password', () async {
      final user = await authService.signIn('bruh@bruh.com', 'password123');
      expect(user, isNotNull);
      expect(user?.email, 'bruh@bruh.com');
    });

    test('Get current user after sign in', () async {
      await authService.signIn('bruh@bruh.com', 'password123');
      final currentUser = authService.currentUser;
      expect(currentUser, isNotNull);
      expect(currentUser?.email, 'bruh@bruh.com');
    });

    test('Sign Out user', () async {
      await authService.signIn('bruh@bruh.com', 'password123');
      await authService.signOut();
      final currentUser = authService.currentUser;
      expect(currentUser, isNull);
    });
  });
}
