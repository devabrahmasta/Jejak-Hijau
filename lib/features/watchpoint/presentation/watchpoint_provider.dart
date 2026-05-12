


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/watchpoint_remote_source.dart';
import '../data/watchpoint_repository.dart';
import '../data/konsesi_repository.dart';
import '../domain/watchpoint_model.dart';
import '../domain/konsesi_model.dart';
import '../../../services/supabase_service.dart';
import '../../../services/api_service.dart';

part 'watchpoint_provider.g.dart';



@riverpod
WatchpointRemoteSource watchpointRemoteSource(Ref ref) {
  return WatchpointRemoteSource(SupabaseService.instance);
}

@riverpod
WatchpointRepository watchpointRepository(Ref ref) {
  return WatchpointRepository(ref.watch(watchpointRemoteSourceProvider));
}

@riverpod
KonsesiRepository konsesiRepository(Ref ref) {
  return KonsesiRepository(ApiService.instance);
}



@riverpod
class WatchpointNotifier extends _$WatchpointNotifier {
  @override
  Future<List<WatchpointModel>> build() async {
    // TODO: Fetch data watchpoint dari repository



    return []; // Stub kosong
  }


  Future<void> addWatchpoint({
    required LatLng location,
    required String alias,
    String? description,
    String? photoUrl,
  }) async {
    // TODO: Implementasi



    throw UnimplementedError('addWatchpoint belum diimplementasi');
  }


  Future<void> removeWatchpoint(String watchpointId) async {
    // TODO: Implementasi
    throw UnimplementedError('removeWatchpoint belum diimplementasi');
  }
}



@riverpod
class SelectedMapLocation extends _$SelectedMapLocation {
  @override
  LatLng? build() => null;

  void select(LatLng location) => state = location;
  void clear() => state = null;
}


@riverpod
Future<List<KonsesiModel>> konsesiLayer(Ref ref) async {
  // TODO: Implementasi
  return [];
}
