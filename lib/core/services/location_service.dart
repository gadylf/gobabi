import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<LocationPermission> requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    permission = await Geolocator.requestPermission();
    permission = await Geolocator.checkPermission();
    return permission;
  }
}
