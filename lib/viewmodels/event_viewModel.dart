import 'package:flutter/material.dart';
import 'package:team4_group_project/models/remote_services.dart';
//WHY DO I NEED TO "SHOW" THIS???? thats actually rediculous
import 'package:team4_group_project/models/user_service.dart' show getCurrentUserId;


class EventViewModel extends ChangeNotifier {
  RemoteServices _remoteServices = RemoteServices();
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> GetEvents() async {
    _setLoading(true);
    _error = null;
    try {
      final userid = getCurrentUserId();
      await _remoteServices.getUserEvents(userid as String);
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }
}
