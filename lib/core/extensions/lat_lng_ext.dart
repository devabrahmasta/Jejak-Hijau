


import 'package:latlong2/latlong.dart';

extension LatLngExtension on LatLng {


  String toDisplayString({int decimalPlaces = 6}) {
    return '${latitude.toStringAsFixed(decimalPlaces)}, '
        '${longitude.toStringAsFixed(decimalPlaces)}';
  }


  String toShortString() => toDisplayString(decimalPlaces: 4);



  String toDmsString() {
    final lat = _toDms(latitude.abs(), latitude >= 0 ? 'N' : 'S');
    final lng = _toDms(longitude.abs(), longitude >= 0 ? 'E' : 'W');
    return '$lat, $lng';
  }

  String _toDms(double decimal, String direction) {
    final degrees = decimal.truncate();
    final minutesDecimal = (decimal - degrees) * 60;
    final minutes = minutesDecimal.truncate();
    final seconds = (minutesDecimal - minutes) * 60;
    return '$degrees°$minutes\'${seconds.toStringAsFixed(2)}"$direction';
  }


  bool get isValid =>
      latitude >= -90 && latitude <= 90 &&
      longitude >= -180 && longitude <= 180;


  Map<String, double> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
      };


  double distanceTo(LatLng other) {
    const distance = Distance();
    return distance(this, other);
  }


  double distanceInKmTo(LatLng other) => distanceTo(other) / 1000;
}

extension LatLngNullableExtension on LatLng? {
  bool get isNullOrInvalid => this == null || !this!.isValid;
}

extension LatLngFromJson on Map<String, dynamic> {
  LatLng? toLatLng() {
    final lat = this['latitude'] as double?;
    final lng = this['longitude'] as double?;
    if (lat == null || lng == null) return null;
    return LatLng(lat, lng);
  }
}
