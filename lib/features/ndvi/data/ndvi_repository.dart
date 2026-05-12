


import '../domain/ndvi_result_model.dart';
import '../../../core/errors/failure.dart';
import 'ndvi_remote_source.dart';

class NdviRepository {
  const NdviRepository(this._remoteSource);

  final NdviRemoteSource _remoteSource;

  Future<(NdviResult?, Failure?)> fetchNdvi({
    required String watchpointId,
    required String startDate,
    required String endDate,
  }) async {
    try {
      final result = await _remoteSource.fetchNdvi(
        watchpointId: watchpointId,
        startDate: startDate,
        endDate: endDate,
      );
      return (result, null);
    } catch (e) {
      return (null, ServerFailure(message: e.toString(), statusCode: 500));
    }
  }
}
