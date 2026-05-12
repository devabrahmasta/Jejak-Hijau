


import 'package:freezed_annotation/freezed_annotation.dart';
import 'ndvi_status.dart';

part 'ndvi_result_model.freezed.dart';
part 'ndvi_result_model.g.dart';


@freezed
class NdviDataPoint with _$NdviDataPoint {
  const factory NdviDataPoint({
    required DateTime date,
    required double ndviValue,

    @Default(0) double cloudCoverPercent,

    String? imageUrl,
  }) = _NdviDataPoint;

  factory NdviDataPoint.fromJson(Map<String, dynamic> json) =>
      _$NdviDataPointFromJson(json);
}

extension NdviDataPointExtension on NdviDataPoint {
  NdviStatusLevel get status {
    if (ndviValue < 0) return NdviStatusLevel.nonVegetation;
    if (ndviValue < 0.2) return NdviStatusLevel.critical;
    if (ndviValue < 0.5) return NdviStatusLevel.declining;
    return NdviStatusLevel.healthy;
  }

  bool get isReliable => cloudCoverPercent < 30;
}


@freezed
class NdviResult with _$NdviResult {
  const factory NdviResult({
    required String watchpointId,


    required List<NdviDataPoint> dataPoints,


    required NdviStatusLevel currentStatus,


    required double latestNdvi,


    double? ndviOneYearAgo,


    double? changePercent,

    DateTime? lastUpdated,
    String? analysisNote,
  }) = _NdviResult;

  factory NdviResult.fromJson(Map<String, dynamic> json) =>
      _$NdviResultFromJson(json);
}

extension NdviResultExtension on NdviResult {
  bool get hasSignificantChange =>
      changePercent != null && changePercent!.abs() > 10;

  bool get isImproving =>
      changePercent != null && changePercent! > 0;
}
