import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Simple ChangeNotifier wrapper around FirebaseAuth state.
class AuthStateProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get user => _auth.currentUser;

  AuthStateProvider() {
    // Listen to auth state changes and notify listeners.
    _auth.authStateChanges().listen((_) => notifyListeners());
  }

  Future<void> signOut() async {
    await _auth.signOut();
    notifyListeners();
  }
}
