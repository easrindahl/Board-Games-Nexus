//models that contain class data and types for app.

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String id;
  String name;
  String email;
  // Editable profile fields type beat
  String bio;
  String photoUrl;
  String phone;
  Timestamp? createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio = '',
    this.photoUrl = '',
    this.phone = '',
    this.createdAt,
  });

  factory UserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      bio: data['bio'] ?? '',
      photoUrl: data['photoUrl'] ?? '',
      phone: data['phone'] ?? '',
      createdAt: data['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'email': email,
      'bio': bio,
      'photoUrl': photoUrl,
      'phone': phone,
    };

    if (createdAt != null) {
      map['createdAt'] = createdAt;
    }

    return map;
  }
}