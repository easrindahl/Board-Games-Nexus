import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geocoding/geocoding.dart';

GeopointFromAddress(String address) async {

    await locationFromAddress(address).then((locations) {
      if (locations.isNotEmpty) {
        final location = locations.first;
        return(GeoPoint(location.latitude, location.longitude));
      }
    }
    );
}

latitudeFromAddress(String address) async {
  double lat = 0.0;
    await locationFromAddress(address).then((locations) {
      if (locations.isNotEmpty) {
        final location = locations.first;
        lat = location.latitude;
      }
    }
    );
    return lat;
}

longitudeFromAddress(String address) async {
  double lon = 0.0;
    await locationFromAddress(address).then((locations) {
      if (locations.isNotEmpty) {
        final location = locations.first;
        lon = location.longitude;
      }
    }
    );
    return lon;
}
