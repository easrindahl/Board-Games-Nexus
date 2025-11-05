//models that contain class data and types for app.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'event_handler.dart';

class UserModel {
  String id;
  String name;
  String email;
  // Editable profile fields type beat
  String bio;
  String address;
  String photoUrl;
  String phone;
  Timestamp? createdAt;
  //I LOVE LISTS YAYYYYY (shouts out python lists)
  List<String>? tools;
  List<String>? games;
  List<EventModel>? events;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio = '',
    this.address = '',
    this.photoUrl = '',
    this.phone = '',
    this.tools,
    this.games,
    this.events,
    this.createdAt,
  });

  factory UserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      bio: data['bio'] ?? '',
      address: data['address'] ?? '',
      photoUrl: data['photoUrl'] ?? '',
      phone: data['phone'] ?? '',
      tools: List<String>.from(data['tools'] ?? []),
      games: List<String>.from(data['games'] ?? []),
      //events parsing to be added later
      createdAt: data['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'email': email,
      'bio': bio,
      'address': address,
      'photoUrl': photoUrl,
      'phone': phone,
      'tools': tools,
      'games': games,
      //events to be added later
    };

    if (createdAt != null) {
      map['createdAt'] = createdAt;
    }

    return map;
  }

  // Editable fields mutators
  void changeName(String newName) {
    name = newName;
  }

  void changeAddress(String newAddress) {
    address = newAddress;
  }

  void changeBio(String newBio) {
    bio = newBio;
  }

  void changePhotoUrl(String newPhotoUrl) {
    photoUrl = newPhotoUrl;
  }

  void changePhone(String newPhone) {
    phone = newPhone;
  }

  void addTools(String newTool) {
    tools ??= [];
    tools!.add(newTool);
  }

  void addGames(String newGame) {
    games ??= [];
    games!.add(newGame);
  }

  // Accessors
  String getName() {
    return name;
  }

  String getBio() {
    return bio;
  }

  String getAddress() {
    return address;
  }

  //not sure why u would want this but i guess it may be handy!
  String getPhotoUrl() {
    return photoUrl;
  }

  String getPhone() {
    return phone;
  }

  List<String>? getTools() {
    return tools;
  }

  String getToolsAsString() {
    return tools?.join(', ') ?? '';
  }
}
/*
class UserService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Stream<UserModel?> get currentUser {
    return FirebaseAuth.instance.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      try {
        final doc = await _firestore.collection('Users').doc(user.uid).get();
        return doc.exists ? UserModel.fromDocument(doc) : null;
      } catch (e) {
        print('Error getting user data: $e');
        return null;
      }
    });
  }

  //I hate flutter and i hate this db batching system lol
  static Future<void> createUser(
    UserModel user, {
    Map<String, Map<String, dynamic>>? subcollections,
  }) async {
    final docRef = _firestore.collection('Users').doc(user.id);
    final batch = _firestore.batch();

    //there's def a better way to seperatly push each value but this is what i got for now
    final data = {
      'id': user.id,
      'name': user.name,
      'email': user.email,
      'bio': user.bio,
      'photoUrl': user.photoUrl,
      'phone': user.phone,
      'createdAt': FieldValue.serverTimestamp(),
      'tools': user.tools,
    };

    batch.set(docRef, data);
    try {
      await batch.commit();
    } catch (e) {
      print('Error creating user with subcollections: $e');
      rethrow;
    }
  }

  //creates user if they aren't in the databse yet.
  static Future<void> createUserIfNotExists(
    UserModel user, {
    Map<String, Map<String, dynamic>>? subcollections,
  }) async {
    final docRef = _firestore.collection('Users').doc(user.id);
    try {
      final snapshot = await docRef.get();
      if (!snapshot.exists) {
        await createUser(user, subcollections: subcollections);
      }
    } catch (e) {
      print('Error in createUserIfNotExists: $e');
      rethrow;
    }
  }

  /// Update an existing user document. `fields` should contain the keys to update.
  /// This performs a merge update so unspecified fields are preserved.
  static Future<void> updateUser(String id, Map<String, dynamic> fields) async {
    final docRef = _firestore.collection('Users').doc(id);
    try {
      await docRef.set(fields, SetOptions(merge: true));
    } catch (e) {
      print('Error updating user $id: $e');
      rethrow;
    }
  }
}
*/
