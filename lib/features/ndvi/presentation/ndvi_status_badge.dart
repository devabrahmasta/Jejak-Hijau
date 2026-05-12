


import 'package:flutter/material.dart';
import '../domain/ndvi_status.dart';
import '../../../core/utils/ndvi_calculator.dart';


class NdviStatusBadge extends StatelessWidget {
  const NdviStatusBadge({
    super.key,
    required this.status,
    this.ndviValue,
    this.showValue = true,
    this.compact = false,
  });

  final NdviStatusLevel status;
  final double? ndviValue;
  final bool showValue;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _colorForStatus(status, theme);
    final textColor = _isDark(color) ? Colors.white : Colors.black87;

    if (compact) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: Text(
          '${status.emoji} ${status.label}',
          style: theme.textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    }

    return Chip(
      avatar: Text(status.emoji, style: const TextStyle(fontSize: 16)),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            status.label,
            style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
          ),
          if (showValue && ndviValue != null) ...[
            const SizedBox(width: 6),
            Text(
              '(${ndviValue!.toStringAsFixed(3)})',
              style: TextStyle(
                color: textColor.withValues(alpha: 0.7),
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
      backgroundColor: color.withValues(alpha: 0.15),
      side: BorderSide(color: color.withValues(alpha: 0.5)),
    );
  }

  Color _colorForStatus(NdviStatusLevel status, ThemeData theme) {
    return switch (status) {
      NdviStatusLevel.healthy => const Color(0xFF1A4731),
      NdviStatusLevel.declining => const Color(0xFFF4A261),
      NdviStatusLevel.critical => const Color(0xFFD62839),
      NdviStatusLevel.nonVegetation => Colors.blueGrey,
      NdviStatusLevel.unknown => theme.colorScheme.onSurfaceVariant,
    };
  }

  bool _isDark(Color color) {
    final luminance = color.computeLuminance();
    return luminance < 0.5;
  }
}
