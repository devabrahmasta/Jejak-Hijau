


import 'package:freezed_annotation/freezed_annotation.dart';

part 'konsesi_model.freezed.dart';
part 'konsesi_model.g.dart';


enum KonsesiType {
  hphti,    // Hak Pengusahaan Hutan Tanaman Industri
  hph,      // Hak Pengusahaan Hutan (kayu alam)
  htg,      // Hutan Tanaman Gambut
  restorasi, // Restorasi Ekosistem
  other,
}

@freezed
class KonsesiModel with _$KonsesiModel {
  const factory KonsesiModel({
    required String id,
    required String nama,
    required String perusahaan,
    required KonsesiType type,


    String? geometryJson,


    double? luasHektar,


    int? tahunIzin,


    int? tahunExpiry,

    @Default(true) bool isActive,
  }) = _KonsesiModel;

  factory KonsesiModel.fromJson(Map<String, dynamic> json) =>
      _$KonsesiModelFromJson(json);
}
