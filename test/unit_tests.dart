// 📁 test/user_repository_test.dart

import 'package:flutter_test/flutter_test.dart';
//import 'package:test/test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

// Import your files (adjust paths as necessary)
import '../lib/models/user_handler.dart'; 
import '../test/UserTestsHelper.dart'; 

void main() {
  //fake fire store and injectino layer
  late FakeFirebaseFirestore fakeFirestore;
  late UserRepository userRepository;
  
  //fake user id needed for testing
  const testUserId = 'user_abc123';

  setUp(() {
    // 1. Initialize the in-memory database and the repository before each test
    fakeFirestore = FakeFirebaseFirestore();
    userRepository = UserRepository(firestore: fakeFirestore);
  });

  group('UserRepository Firestore Operations', () {
    
    test('Creating a new user based on specific supplied data', () async {
      final newUser = UserModel(
        id: testUserId,
        name: 'Mason',
        email: 'hi@hi.com',
        bio: 'An awesome bio!',
        tools: ['Dice', 'Cards'],
        createdAt: Timestamp.now(),
      );

      await userRepository.saveUser(newUser);

      //retreive created user based on firestore getting user function
      final snapshot = await fakeFirestore.collection('users').doc(testUserId).get();
      final data = snapshot.data();

      expect(snapshot.exists, isTrue);
      expect(data?['name'], equals('Mason'));
      expect(data?['email'], equals('hi@hi.com'));
      expect(data?['tools'], contains('Dice'));
      expect(data?['tools'], contains('Cards'));
      expect(data?['bio'], equals('An awesome bio!'));
      
    });

    test('Update user based on last user id (changes name, email, bio, and other tools section)', () async {
      //fake user data
      const existingData = {
        'name': 'John Smith',
        'email': 'hi@hi2.com',
        'bio': 'Test user for retrieval.',
        'games': ['Catan', 'Minecraft'],
      };
      await fakeFirestore.collection('users').doc(testUserId).set(existingData);

      //helper function that used as a middle man for the fake firestore
      final fetchedUser = await userRepository.getUser(testUserId);

      expect(fetchedUser, isNotNull);
      expect(fetchedUser!.id, equals(testUserId));
      expect(fetchedUser.getName(), equals('John Smith'));
      expect(fetchedUser.getGames(), contains('Catan'));
    });

    test('null with non real user ', () async {
      //general getUser based on usermModel class
      final fetchedUser = await userRepository.getUser('non_existent_id');

      expect(fetchedUser, isNull);
    });
  });
}