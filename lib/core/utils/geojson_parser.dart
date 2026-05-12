

// TODO: Implementasi lengkap oleh developer fitur watchpoint

import 'dart:convert';
import 'package:latlong2/latlong.dart';


class GeoJsonFeature {
  const GeoJsonFeature({
    required this.id,
    required this.coordinates,
    this.properties = const {},
  });

  final String id;
  final List<LatLng> coordinates;
  final Map<String, dynamic> properties;
}


class GeoJsonParser {
  const GeoJsonParser._();



  static List<GeoJsonFeature> parseFeatureCollection(String rawJson) {
    // TODO: Implementasi menggunakan package geojson_vi




    throw UnimplementedError('GeoJsonParser.parseFeatureCollection belum diimplementasi');
  }


  static Future<List<GeoJsonFeature>> parseFromString(String jsonString) async {
    // TODO: Implementasi
    throw UnimplementedError('GeoJsonParser.parseFromString belum diimplementasi');
  }


  static LatLng _geoJsonCoordToLatLng(List<double> coord) {

    return LatLng(coord[1], coord[0]);
  }



  static bool isPointInPolygon(LatLng point, List<LatLng> polygon) {
    bool inside = false;
    int j = polygon.length - 1;

    for (int i = 0; i < polygon.length; j = i++) {
      final xi = polygon[i].longitude;
      final yi = polygon[i].latitude;
      final xj = polygon[j].longitude;
      final yj = polygon[j].latitude;

      final intersect = ((yi > point.latitude) != (yj > point.latitude)) &&
          (point.longitude < (xj - xi) * (point.latitude - yi) / (yj - yi) + xi);

      if (intersect) inside = !inside;
    }

    return inside;
  }
}
