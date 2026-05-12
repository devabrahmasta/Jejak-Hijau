

// TODO: Implementasi render polygon GeoJSON di atas peta

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'watchpoint_provider.dart';



class KonsesiLayerWidget extends ConsumerWidget {
  const KonsesiLayerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final konsesiAsync = ref.watch(konsesiLayerProvider);

    return konsesiAsync.when(
      data: (konsesiList) {
        // TODO: Konversi KonsesiModel.geometryJson ke LatLng polygon

        return const PolygonLayer(polygons: []);
      },
      loading: () => const PolygonLayer(polygons: []),
      error: (_, __) => const PolygonLayer(polygons: []),
    );
  }
}
