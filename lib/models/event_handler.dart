//models that contain class data and types for app.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'poll_handler.dart';

class EventModel {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String EventId;
  String Title;
  // Keep a single DateTime in the model (convert to/from Timestamp for Firestore)
  DateTime EventDateAndTime;
  String EventLocation;
  String Description;
  List<PollModel>? Polls;
  List<String> Attendees;

  EventModel({
    required this.EventId,
    required this.Title,
    required this.EventDateAndTime,
    this.Description = '',
    this.EventLocation = '',
    this.Polls,
    this.Attendees = const [],
  });

  factory EventModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EventModel(
      EventId: doc.id,
      Title: data['Title'] ?? '',
      EventDateAndTime: data['EventDate'] as DateTime,
      Description: data['Description'] ?? '',
      EventLocation: data['EventLocation'] ?? '',
      //will be List<Polls> when implimented
      Polls: List<PollModel>.from(data['Polls'] ?? {}),
      Attendees: List<String>.from(data['Attendees'] ?? []),
      //events parsing to be added later
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'EventId': EventId,
      'Title': Title,
      'EventDate': EventDateAndTime,
      'Description': Description,
      'EventLocation': EventLocation,
      'Polls': Polls,
      'Attendees': Attendees,
    };

    return map;
  }

  //from map function for events
  factory EventModel.fromMap(Map<String, dynamic> data) {
    return EventModel(
      EventId: data['EventId'] ?? '',
      Title: data['Title'] ?? '',
      EventDateAndTime: data['EventDate'] as DateTime,
      Description: data['Description'] ?? '',
      EventLocation: data['EventLocation'] ?? '',
      Polls: List<PollModel>.from(data['Polls'] ?? {}),
      Attendees: List<String>.from(data['Attendees'] ?? []),
    );
  }

  //create event function

  static Future<void> CreateEvent(
    String Title,
    String EventDate,
    String Description,
    Timestamp EventTime,
    String EventLocation,
    List<String> Polls,
  ) async {
    final collectionRef = _firestore.collection('Events');
    final batch = _firestore.batch();
    // create a new doc reference so we can use the generated id
    final newDoc = collectionRef.doc();
    final data = {
      'EventId': newDoc.id,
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

  getTitle() {
    return Title;
  }

  getDescription() {
    return Description;
  }

  getEventDate() {
    return EventDateAndTime;
  }


  getEventLocation() {
    return EventLocation;
  }

  getPolls() {
    return Polls;
  }

  getAttendees() {
    return Attendees;
  }
}
