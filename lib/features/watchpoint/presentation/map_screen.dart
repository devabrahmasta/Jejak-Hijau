

// TODO: Implementasi lengkap oleh developer fitur watchpoint

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../app/router.dart';
import '../../../core/constants/map_constants.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/error_widget.dart';
import '../../../core/widgets/skeleton_card.dart';
import '../../auth/presentation/auth_provider.dart';
import 'watchpoint_provider.dart';
import 'pin_form_sheet.dart';
import 'konsesi_layer_widget.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final _mapController = MapController();
  bool _showSatellite = false;

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  void _onMapTap(TapPosition tapPosition, LatLng location) {
    ref.read(selectedMapLocationProvider.notifier).select(location);
    _showPinFormSheet(location);
  }

  void _showPinFormSheet(LatLng location) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PinFormSheet(location: location),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final watchpointsAsync = ref.watch(watchpointNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.forest_rounded, color: cs.primary),
            const SizedBox(width: 8),
            const Text('Peta Pemantauan'),
          ],
        ),
        actions: [

          IconButton(
            icon: Icon(_showSatellite ? Icons.map_outlined : Icons.satellite_alt_outlined),
            tooltip: _showSatellite ? 'Tampilan Peta' : 'Tampilan Satelit',
            onPressed: () => setState(() => _showSatellite = !_showSatellite),
          ),

          IconButton(
            icon: const Icon(Icons.dynamic_feed_outlined),
            tooltip: 'Feed Komunitas',
            onPressed: () => context.go(AppRoutes.feed),
          ),

          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Keluar',
            onPressed: () => ref.read(authNotifierProvider.notifier).signOut(),
          ),
        ],
      ),
      body: Stack(
        children: [

          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: MapConstants.defaultCenter,
              initialZoom: MapConstants.defaultZoom,
              minZoom: MapConstants.minZoom,
              maxZoom: MapConstants.maxZoom,
              onTap: _onMapTap,
            ),
            children: [

              TileLayer(
                urlTemplate: _showSatellite
                    ? MapConstants.esriSatelliteTileUrl
                    : MapConstants.osmTileUrl,
                userAgentPackageName: 'com.jejakHijau.app',
              ),


              const KonsesiLayerWidget(),


              watchpointsAsync.when(
                data: (watchpoints) => MarkerLayer(
                  markers: watchpoints.map((wp) {
                    return Marker(
                      point: wp.latLng,
                      width: MapConstants.markerSize,
                      height: MapConstants.markerSize,
                      child: Semantics(
                        label: 'Titik pantau: ${wp.alias}',
                        button: true,
                        child: GestureDetector(
                          onTap: () => context.go(
                            AppRoutes.ndviPath(wp.id),
                          ),
                          child: Icon(
                            Icons.location_on_rounded,
                            color: cs.primary,
                            size: MapConstants.markerSize,
                            shadows: const [
                              Shadow(
                                color: Colors.black26,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                loading: () => const MarkerLayer(markers: []),
                error: (_, __) => const MarkerLayer(markers: []),
              ),


              RichAttributionWidget(
                attributions: [
                  TextSourceAttribution(
                    _showSatellite
                        ? MapConstants.esriAttribution
                        : MapConstants.osmAttribution,
                  ),
                ],
              ),
            ],
          ),


          if (watchpointsAsync.hasError)
            Positioned(
              bottom: 80,
              left: 16,
              right: 16,
              child: AppErrorWidget(
                message: 'Gagal memuat titik pantau',
                compact: true,
                onRetry: () => ref.invalidate(watchpointNotifierProvider),
              ),
            ),
        ],
      ),


      floatingActionButton: Semantics(
        label: 'Tap peta untuk menambah titik pantau baru',
        child: FloatingActionButton.extended(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Tap pada peta untuk menambah titik pantau'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          backgroundColor: cs.primary,
          foregroundColor: cs.onPrimary,
          icon: const Icon(Icons.add_location_alt_outlined),
          label: const Text('Titik Baru'),
        ),
      ),
    );
  }
}
