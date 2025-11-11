import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Simple HomeViewModel demonstrating MVVM with ChangeNotifier.
/// Keeps auth/sign-out logic out of the UI.
class HomeViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> signOut() async {
    _setLoading(true);
    _error = null;
    try {
      await FirebaseAuth.instance.signOut();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  /// Optional initialization hook for the Home view.
  /// Use this to load any data needed by the Home screen when it appears.
  Future<void> init() async {
    // Placeholder: load initial data here if needed.
  }

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }
}
