//models that contain class data and types for app.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'poll_handler.dart';

class EventModel {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String EventId;
  String Title;
  String EventDate;
  Timestamp? EventTime;
  String EventLocation;
  String Description;
  List<PollModel>? Polls;

  EventModel({
    required this.EventId,
    required this.Title,
    required this.EventDate,
    this.Description = '',
    this.EventTime,
    this.EventLocation = '',
    this.Polls,
  });

  factory EventModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EventModel(
      EventId: doc.id,
      Title: data['Title'] ?? '',
      EventDate: data['EventDate'] ?? '',
      Description: data['Description'] ?? '',
      EventLocation: data['EventLocation'] ?? '',
      //will be List<Polls> when implimented
      Polls: List<PollModel>.from(data['Polls'] ?? {}),
      //events parsing to be added later
      EventTime: data['EventTime'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'EventId': EventId,
      'Title': Title,
      'EventDate': EventDate,
      'Description': Description,
      'EventLocation': EventLocation,
      'Polls': Polls,
      'EventTime': EventTime,
    };

    return map;
  }

  //from map function for events
  factory EventModel.fromMap(Map<String, dynamic> data) {
    return EventModel(
      EventId: data['EventId'] ?? '',
      Title: data['Title'] ?? '',
      EventDate: data['EventDate'] ?? '',
      Description: data['Description'] ?? '',
      EventLocation: data['EventLocation'] ?? '',
      Polls: List<PollModel>.from(data['Polls'] ?? {}),
      EventTime: data['EventTime'] as Timestamp?,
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
    return EventDate;
  }

  getEventTime() {
    return EventTime;
  }

  getEventLocation() {
    return EventLocation;
  }

  getPolls() {
    return Polls;
  }
}
