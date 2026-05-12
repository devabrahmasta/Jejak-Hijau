

// TODO: Implementasi lengkap oleh developer fitur watchpoint

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/utils/geojson_parser.dart';
import '../services/api_service.dart';
import '../core/constants/api_constants.dart';

part 'geojson_service.g.dart';


class GeoJsonService {
  const GeoJsonService(this._apiService);

  final ApiService _apiService;




  Future<List<GeoJsonFeature>> loadFromAsset(String assetPath) async {
    // TODO: Implementasi


    throw UnimplementedError('loadFromAsset belum diimplementasi');
  }




  Future<List<GeoJsonFeature>> loadKonsesiLayer() async {
    // TODO: Implementasi


    throw UnimplementedError('loadKonsesiLayer belum diimplementasi');
  }



  // TODO: Implementasi cache menggunakan shared_preferences atau hive

}

@riverpod
GeoJsonService geoJsonService(Ref ref) {
  return GeoJsonService(ApiService.instance);
}
