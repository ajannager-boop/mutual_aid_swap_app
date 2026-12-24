import 'package:geolocator/geolocator.dart';

/// Kullanıcı konumunu almak için basit bir servis.
/// Web/hesaplama ortamında geolocator plugin'ı kullanılır.
class LocationService {
  LocationService._();

  static Future<Position?> getCurrentPosition() async {
    try {
      final position = await Geolocator.getCurrentPosition();
      return position;
    } catch (_) {
      return null;
    }
  }
}
