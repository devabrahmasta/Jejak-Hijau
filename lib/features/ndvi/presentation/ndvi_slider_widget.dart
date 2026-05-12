

// TODO: Implementasi lengkap dengan chart time-series

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ndvi_provider.dart';
import '../../../core/extensions/datetime_ext.dart';


class NdviSliderWidget extends ConsumerWidget {
  const NdviSliderWidget({super.key, required this.watchpointId});

  final String watchpointId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dateRange = ref.watch(ndviDateRangeNotifierProvider);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final minDate = DateTime(2019, 1); // Sentinel-2 data mulai tersedia
    final maxDate = DateTime.now();
    final totalDays = maxDate.difference(minDate).inDays.toDouble();

    final startVal = dateRange.startDate.difference(minDate).inDays.toDouble();
    final endVal = dateRange.endDate.difference(minDate).inDays.toDouble();

    return Semantics(
      label: 'Slider rentang waktu NDVI: '
          '${dateRange.startDate.toNdviChartLabel()} - '
          '${dateRange.endDate.toNdviChartLabel()}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateRange.startDate.toNdviChartLabel(),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: cs.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Rentang Analisis',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              Text(
                dateRange.endDate.toNdviChartLabel(),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: cs.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),


          RangeSlider(
            values: RangeValues(startVal, endVal),
            min: 0,
            max: totalDays,
            divisions: (totalDays / 30).round(), // Per bulan
            activeColor: cs.primary,
            inactiveColor: cs.primaryContainer,
            onChanged: (range) {
              final newStart = minDate.add(Duration(days: range.start.toInt()));
              final newEnd = minDate.add(Duration(days: range.end.toInt()));
              ref.read(ndviDateRangeNotifierProvider.notifier)
                ..updateStartDate(newStart)
                ..updateEndDate(newEnd);
            },
            onChangeEnd: (range) {

              ref.invalidate(ndviDataProvider(watchpointId));
            },
          ),


          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _PresetChip(
                  label: '3 Bulan',
                  onTap: () => _setPreset(ref, const Duration(days: 90)),
                ),
                _PresetChip(
                  label: '6 Bulan',
                  onTap: () => _setPreset(ref, const Duration(days: 180)),
                ),
                _PresetChip(
                  label: '1 Tahun',
                  onTap: () => _setPreset(ref, const Duration(days: 365)),
                ),
                _PresetChip(
                  label: '2 Tahun',
                  onTap: () => _setPreset(ref, const Duration(days: 730)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _setPreset(WidgetRef ref, Duration duration) {
    final now = DateTime.now();
    ref.read(ndviDateRangeNotifierProvider.notifier)
      ..updateStartDate(now.subtract(duration))
      ..updateEndDate(now);
    ref.invalidate(ndviDataProvider(watchpointId));
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        label: Text(label),
        onPressed: onTap,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
