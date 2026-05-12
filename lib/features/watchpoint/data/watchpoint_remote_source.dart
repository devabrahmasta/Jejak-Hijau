

// TODO: Implementasi lengkap oleh developer fitur watchpoint

import '../../../services/supabase_service.dart';
import '../domain/watchpoint_model.dart';

class WatchpointRemoteSource {
  const WatchpointRemoteSource(this._supabase);

  final SupabaseService _supabase;

  static const _table = 'watchpoints';


  Future<List<WatchpointModel>> fetchAll({int page = 0, int limit = 50}) async {
    // TODO: Implementasi






    throw UnimplementedError('fetchAll belum diimplementasi');
  }


  Future<List<WatchpointModel>> fetchByUser(String userId) async {
    // TODO: Implementasi
    throw UnimplementedError('fetchByUser belum diimplementasi');
  }


  Future<WatchpointModel> create(WatchpointModel watchpoint) async {
    // TODO: Implementasi
    throw UnimplementedError('create belum diimplementasi');
  }


  Future<WatchpointModel> update(WatchpointModel watchpoint) async {
    // TODO: Implementasi
    throw UnimplementedError('update belum diimplementasi');
  }


  Future<void> delete(String watchpointId) async {
    // TODO: Implementasi
    throw UnimplementedError('delete belum diimplementasi');
  }


  Stream<List<WatchpointModel>> watchAll() {
    // TODO: Implementasi dengan Supabase Realtime
    throw UnimplementedError('watchAll belum diimplementasi');
  }
}
