


import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'watchpoint_model.freezed.dart';
part 'watchpoint_model.g.dart';

@freezed
class WatchpointModel with _$WatchpointModel {
  const factory WatchpointModel({
    required String id,
    required String alias,
    required double latitude,
    required double longitude,
    String? description,
    String? photoUrl,
    required String createdByUserId,
    String? createdByAlias,
    @Default(false) bool isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,


    String? konsesiId,
  }) = _WatchpointModel;

  factory WatchpointModel.fromJson(Map<String, dynamic> json) =>
      _$WatchpointModelFromJson(json);
}

extension WatchpointModelExtension on WatchpointModel {
  LatLng get latLng => LatLng(latitude, longitude);
}
