//models that contain class data for our event data
//TO BE CHANGED

import 'package:cloud_firestore/cloud_firestore.dart';

class Eventmodel {
  late String id;



  Map<String, dynamic> toMap() {
    return {
      'id': id,
    };
  }
}