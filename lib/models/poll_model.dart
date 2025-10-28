//models that contain class data and types for app.

import 'package:cloud_firestore/cloud_firestore.dart';

class PollModel {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String PollId;

  String Title;
  String EventDate;
  Timestamp? EventTime;
  String EventLocation;
  String Description;
  //will be List<Polls> when implimented
  List<String>? Polls;

  PollModel({
    required this.PollId,

    required this.Title,
    required this.EventDate,
    this.Description = '',
    this.EventTime,
    this.EventLocation = '',
    this.Polls,
  });

  factory PollModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PollModel(
      PollId: doc.id,

      Title: data['Title'] ?? '',
      EventDate: data['EventDate'] ?? '',
      Description: data['Description'] ?? '',
      EventLocation: data['EventLocation'] ?? '',
      //will be List<Polls> when implimented
      Polls: List<String>.from(data['Polls'] ?? []),
      //events parsing to be added later
      EventTime: data['EventTime'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'PollId': PollId,

      'Title': Title,
      'EventDate': EventDate,
      'Description': Description,
      'EventLocation': EventLocation,
      'Polls': Polls,
      'EventTime': EventTime,
    };
  /*
    if (createdAt != null) {
      map['createdAt'] = createdAt;
    }
*/
    return map;
  }

//create event function
    //to be implimented <3
   static Future<void> CreatePoll(String Title, String EventDate, String Description,
      Timestamp EventTime, String EventLocation, List<String> Polls) async {
      final collectionRef = _firestore.collection('Events');
      final batch = _firestore.batch();
      // create a new doc reference so we can use the generated id
      final newDoc = collectionRef.doc();
      final data = {
        'PollId': newDoc.id,
        'Title': Title,
        'EventDate': EventDate,
        'Description': Description,
        'EventTime': EventTime,
        'EventLocation': EventLocation,
        'Polls': Polls,
        'createdAt': FieldValue.serverTimestamp(),
      };

      batch.set(newDoc, data);
      try {
       await batch.commit();
      } catch (e) {
        print('Error creating event: $e');
        rethrow;
      }
  }

  // Editable fields mutators and getters comings soon... :)
    


}
