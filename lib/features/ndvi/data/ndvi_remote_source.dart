


// TODO: Implementasi lengkap oleh developer fitur NDVI

import '../../../services/api_service.dart';
import '../../../core/constants/api_constants.dart';
import '../domain/ndvi_result_model.dart';

class NdviRemoteSource {
  const NdviRemoteSource(this._apiService);

  final ApiService _apiService;



  Future<NdviResult> fetchNdvi({
    required String watchpointId,
    required String startDate,
    required String endDate,
  }) async {
    // TODO: Implementasi








    throw UnimplementedError('fetchNdvi belum diimplementasi');
  }


  Future<List<DateTime>> fetchAvailableDates({
    required double latitude,
    required double longitude,
    required String startDate,
    required String endDate,
  }) async {
    // TODO: Implementasi
    throw UnimplementedError('fetchAvailableDates belum diimplementasi');
  }


  Future<String> fetchNdviImageUrl({
    required String watchpointId,
    required String date,
  }) async {
    // TODO: Implementasi
    throw UnimplementedError('fetchNdviImageUrl belum diimplementasi');
  }
}
