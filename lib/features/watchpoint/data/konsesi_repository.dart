

// TODO: Implementasi lengkap oleh developer fitur watchpoint

import '../../../core/errors/failure.dart';
import '../../../services/api_service.dart';
import '../../../core/constants/api_constants.dart';
import '../domain/konsesi_model.dart';

class KonsesiRepository {
  const KonsesiRepository(this._apiService);

  final ApiService _apiService;


  Future<(List<KonsesiModel>, Failure?)> fetchAll() async {
    // TODO: Implementasi









    return (<KonsesiModel>[], null); // stub kosong
  }


  Future<(KonsesiModel?, Failure?)> fetchById(String id) async {
    // TODO: Implementasi
    throw UnimplementedError('fetchById belum diimplementasi');
  }
}
