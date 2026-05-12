



import 'package:flutter/material.dart';
import '../constants/map_constants.dart';


enum NdviStatus {

  healthy,


  declining,


  critical,


  nonVegetation,
}

class NdviCalculator {
  const NdviCalculator._();




  static double calculate(double nir, double red) {
    if (nir + red == 0) return 0.0;
    return (nir - red) / (nir + red);
  }


  static NdviStatus classify(double ndvi) {
    if (ndvi < 0.0) return NdviStatus.nonVegetation;
    if (ndvi < MapConstants.ndviDecliningThreshold) return NdviStatus.critical;
    if (ndvi < MapConstants.ndviHealthyThreshold) return NdviStatus.declining;
    return NdviStatus.healthy;
  }


  static Color colorForNdvi(double ndvi) {
    final clamped = ndvi.clamp(-1.0, 1.0);

    if (clamped < 0) {

      return Colors.blue.shade300;
    } else if (clamped < MapConstants.ndviDecliningThreshold) {

      return Color.lerp(Colors.red.shade700, Colors.orange, clamped / MapConstants.ndviDecliningThreshold)!;
    } else if (clamped < MapConstants.ndviHealthyThreshold) {

      final t = (clamped - MapConstants.ndviDecliningThreshold) /
          (MapConstants.ndviHealthyThreshold - MapConstants.ndviDecliningThreshold);
      return Color.lerp(Colors.orange, Colors.lightGreen, t)!;
    } else {

      final t = (clamped - MapConstants.ndviHealthyThreshold) / (1.0 - MapConstants.ndviHealthyThreshold);
      return Color.lerp(Colors.lightGreen, const Color(0xFF1A4731), t)!;
    }
  }



  static double changePercentage(double oldNdvi, double newNdvi) {
    if (oldNdvi == 0) return 0;
    return ((newNdvi - oldNdvi) / oldNdvi.abs()) * 100;
  }


  static String statusLabel(NdviStatus status) {
    return switch (status) {
      NdviStatus.healthy => 'Sehat',
      NdviStatus.declining => 'Menurun',
      NdviStatus.critical => 'Kritis',
      NdviStatus.nonVegetation => 'Non-Vegetasi',
    };
  }


  static double normalize(double ndvi) => (ndvi + 1.0) / 2.0;


  static double denormalize(double normalized) => (normalized * 2.0) - 1.0;
}
