


import 'package:freezed_annotation/freezed_annotation.dart';
import '../../ndvi/domain/ndvi_status.dart';

part 'spot_post_model.freezed.dart';
part 'spot_post_model.g.dart';

@freezed
class SpotPostModel with _$SpotPostModel {
  const factory SpotPostModel({
    required String id,
    required String watchpointId,
    required String createdByUserId,
    required String createdByAlias,
    required String title,
    String? body,
    String? photoUrl,


    double? ndviValue,


    NdviStatusLevel? ndviStatus,


    double? latitude,
    double? longitude,
    String? locationName,

    @Default(0) int likeCount,
    @Default(false) bool isLikedByCurrentUser,
    @Default([]) List<String> tags,

    DateTime? createdAt,
  }) = _SpotPostModel;

  factory SpotPostModel.fromJson(Map<String, dynamic> json) =>
      _$SpotPostModelFromJson(json);
}

extension SpotPostModelExtension on SpotPostModel {
  bool get hasPhoto => photoUrl != null && photoUrl!.isNotEmpty;
  bool get hasNdviData => ndviValue != null;
}
