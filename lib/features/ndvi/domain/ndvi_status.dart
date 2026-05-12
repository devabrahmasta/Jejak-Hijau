



enum NdviStatusLevel {
  healthy,       // Vegetasi sehat (NDVI > 0.5)
  declining,     // Vegetasi menurun (0.2 – 0.5)
  critical,      // Vegetasi kritis / terancam (< 0.2)
  nonVegetation, // Non-vegetasi (NDVI < 0)
  unknown,       // Status belum diketahui
}

extension NdviStatusLevelExtension on NdviStatusLevel {
  String get label => switch (this) {
        NdviStatusLevel.healthy => 'Sehat',
        NdviStatusLevel.declining => 'Menurun',
        NdviStatusLevel.critical => 'Kritis',
        NdviStatusLevel.nonVegetation => 'Non-Vegetasi',
        NdviStatusLevel.unknown => 'Tidak Diketahui',
      };

  String get emoji => switch (this) {
        NdviStatusLevel.healthy => '🌿',
        NdviStatusLevel.declining => '🟡',
        NdviStatusLevel.critical => '🔴',
        NdviStatusLevel.nonVegetation => '🪨',
        NdviStatusLevel.unknown => '❓',
      };

  bool get isCritical => this == NdviStatusLevel.critical;
  bool get isHealthy => this == NdviStatusLevel.healthy;
}
