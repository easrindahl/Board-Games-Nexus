//models that contain class data and types for app.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geocoding/geocoding.dart';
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
  GeoPoint? EventGeoPoint;
  List<String>? Attendees;

  EventModel({
    required this.EventId,
    required this.Title,
    required this.EventDateAndTime,
    this.Description = '',
    this.EventLocation = '',
    this.Polls,
    this.EventGeoPoint,
    this.Attendees,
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
      EventGeoPoint: data['EventGeoPoint'],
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
      'EventGeoPoint': EventGeoPoint,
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
      EventGeoPoint: data['EventGeoPoint'],
    );
  }

  //create event function

  static Future<void> CreateEvent(
    String Title,
    String EventDate,
    String Description,
    Timestamp EventTime,
    String EventLocation,
    List<Map<String, dynamic>> Polls, // AI-generated code: Changed from List<String> to support full poll objects
    List<String> Attendees,
  ) async {
    final collectionRef = _firestore.collection('Events');
    final batch = _firestore.batch();

    //geo point builder
    // null safety for location geocoding
    GeoPoint? geoPoint;
    if (EventLocation.isNotEmpty) {
      try {
        final location = await locationFromAddress(EventLocation);
        if (location.isNotEmpty) {
          final lon = location[0].longitude;
          final lat = location[0].latitude;
          geoPoint = GeoPoint(lat, lon);
        }
      } catch (e) {
        print('Error geocoding location: $e');
        // Continue without geopoint if geocoding fails
      }
    }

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
      'EventGeoPoint': geoPoint, 
      'attendees': Attendees,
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
