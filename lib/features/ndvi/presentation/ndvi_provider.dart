


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/ndvi_remote_source.dart';
import '../data/ndvi_repository.dart';
import '../domain/ndvi_result_model.dart';
import '../../../services/api_service.dart';
import '../../../core/extensions/datetime_ext.dart';

part 'ndvi_provider.g.dart';



@riverpod
NdviRemoteSource ndviRemoteSource(Ref ref) {
  return NdviRemoteSource(ApiService.instance);
}

@riverpod
NdviRepository ndviRepository(Ref ref) {
  return NdviRepository(ref.watch(ndviRemoteSourceProvider));
}




class NdviDateRange {
  const NdviDateRange({required this.startDate, required this.endDate});

  final DateTime startDate;
  final DateTime endDate;

  factory NdviDateRange.defaultRange() {
    final now = DateTime.now();
    return NdviDateRange(
      startDate: now.subtract(const Duration(days: 365)),
      endDate: now,
    );
  }
}

@riverpod
class NdviDateRangeNotifier extends _$NdviDateRangeNotifier {
  @override
  NdviDateRange build() => NdviDateRange.defaultRange();

  void updateStartDate(DateTime date) {
    state = NdviDateRange(startDate: date, endDate: state.endDate);
  }

  void updateEndDate(DateTime date) {
    state = NdviDateRange(startDate: state.startDate, endDate: date);
  }

  void resetToDefault() {
    state = NdviDateRange.defaultRange();
  }
}



@riverpod
Future<NdviResult> ndviData(Ref ref, String watchpointId) async {
  final dateRange = ref.watch(ndviDateRangeNotifierProvider);

  final (result, failure) = await ref.watch(ndviRepositoryProvider).fetchNdvi(
        watchpointId: watchpointId,
        startDate: dateRange.startDate.toApiDate(),
        endDate: dateRange.endDate.toApiDate(),
      );

  if (failure != null) throw Exception(failure.message);
  if (result == null) throw Exception('Data NDVI tidak ditemukan');

  return result;
}
