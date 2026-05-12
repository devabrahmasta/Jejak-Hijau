


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/widgets/error_widget.dart';
import '../../../core/widgets/skeleton_card.dart';
import '../../../core/widgets/app_button.dart';
import '../domain/ndvi_result_model.dart';
import '../domain/ndvi_status.dart';
import 'ndvi_provider.dart';
import 'ndvi_status_badge.dart';
import 'ndvi_slider_widget.dart';

class NdviScreen extends ConsumerWidget {
  const NdviScreen({super.key, required this.watchpointId});

  final String watchpointId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ndviAsync = ref.watch(ndviDataProvider(watchpointId));
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go(AppRoutes.map)),
        title: const Text('Analisis NDVI'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'Bagikan ke Feed',
            onPressed: () => context.go(AppRoutes.feedCreate),
          ),
        ],
      ),
      body: ndviAsync.when(
        data: (ndviResult) => _buildContent(context, ndviResult, theme, cs, ref),
        loading: () => _buildSkeleton(context),
        error: (error, _) => AppErrorWidget(
          message: 'Gagal memuat data NDVI: $error',
          icon: Icons.satellite_alt_outlined,
          onRetry: () => ref.invalidate(ndviDataProvider(watchpointId)),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    NdviResult result,
    ThemeData theme,
    ColorScheme cs,
    WidgetRef ref,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status Vegetasi Saat Ini',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  NdviStatusBadge(
                    status: result.currentStatus,
                    ndviValue: result.latestNdvi,
                  ),
                  const SizedBox(height: 16),


                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          label: 'Nilai NDVI',
                          value: result.latestNdvi.toStringAsFixed(3),
                          icon: Icons.eco_outlined,
                          color: cs.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          label: 'Perubahan',
                          value: result.changePercent != null
                              ? '${result.changePercent!.toStringAsFixed(1)}%'
                              : '-',
                          icon: result.isImproving
                              ? Icons.trending_up
                              : Icons.trending_down,
                          color: result.isImproving ? Colors.green : cs.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),


          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Rentang Analisis', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  NdviSliderWidget(watchpointId: watchpointId),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),


          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Grafik NDVI', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: cs.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.bar_chart_rounded, size: 48, color: cs.onSurfaceVariant),
                          const SizedBox(height: 8),
                          Text(
                            'TODO: Grafik time-series NDVI\n(${result.dataPoints.length} titik data)',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: cs.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),


          AppButton(
            label: 'Bagikan ke Feed Komunitas',
            onPressed: () => context.go(AppRoutes.feedCreate),
            semanticLabel: 'Bagikan temuan NDVI ini ke feed komunitas',
            icon: const Icon(Icons.share_outlined),
            variant: AppButtonVariant.outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildSkeleton(BuildContext context) {
    return SkeletonCard(
      isLoading: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SkeletonMapCard(height: 150),
            const SizedBox(height: 16),
            const SkeletonListTile(),
            const SizedBox(height: 8),
            const SkeletonListTile(),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
