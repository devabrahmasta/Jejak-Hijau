


import '../domain/watchpoint_model.dart';
import '../../../core/errors/failure.dart';
import 'watchpoint_remote_source.dart';

class WatchpointRepository {
  const WatchpointRepository(this._remoteSource);

  final WatchpointRemoteSource _remoteSource;

  Future<(List<WatchpointModel>, Failure?)> fetchAll() async {
    try {
      final data = await _remoteSource.fetchAll();
      return (data, null);
    } catch (e) {
      return (<WatchpointModel>[], UnknownFailure(message: e.toString()));
    }
  }

  Future<(WatchpointModel?, Failure?)> create(WatchpointModel model) async {
    try {
      final data = await _remoteSource.create(model);
      return (data, null);
    } catch (e) {
      return (null, UnknownFailure(message: e.toString()));
    }
  }

  Future<(WatchpointModel?, Failure?)> update(WatchpointModel model) async {
    try {
      final data = await _remoteSource.update(model);
      return (data, null);
    } catch (e) {
      return (null, UnknownFailure(message: e.toString()));
    }
  }

  Future<Failure?> delete(String watchpointId) async {
    try {
      await _remoteSource.delete(watchpointId);
      return null;
    } catch (e) {
      return UnknownFailure(message: e.toString());
    }
  }
}
