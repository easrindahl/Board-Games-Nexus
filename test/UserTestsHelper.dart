// 📁 lib/repositories/user_repository.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import '../lib/models/user_handler.dart';

//ai used for this injectino part, i was very confused based on documentation used for mvvm models.
class UserRepository {
  final FirebaseFirestore _firestore;
  static const String _collectionName = 'users';

  // **CRITICAL:** Dependency Injection for the Firestore instance
  UserRepository({required FirebaseFirestore firestore}) : _firestore = firestore;

  Future<void> saveUser(UserModel user) async {
    final userDoc = _firestore.collection(_collectionName).doc(user.id);
    await userDoc.set(user.toMap(), SetOptions(merge: true));
  }

  // 2. Function to fetch a user
  Future<UserModel?> getUser(String userId) async {
    final snapshot = await _firestore.collection(_collectionName).doc(userId).get();
    //uses our UserModel function though!
    if (snapshot.exists) {
      return UserModel.fromDocument(snapshot);
    }
    return null;
  }
}