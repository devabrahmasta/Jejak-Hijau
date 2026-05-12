


import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';











class SkeletonCard extends StatelessWidget {
  const SkeletonCard({
    super.key,
    required this.child,
    required this.isLoading,
    this.enabled,
    this.effect,
  });


  final Widget child;


  final bool isLoading;


  final bool? enabled;


  final PaintingEffect? effect;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Skeletonizer(
      enabled: enabled ?? isLoading,
      effect: effect ??
          ShimmerEffect(
            baseColor: cs.surfaceContainerHighest,
            highlightColor: cs.surface,
            duration: const Duration(milliseconds: 1200),
          ),
      child: child,
    );
  }
}


class SkeletonListTile extends StatelessWidget {
  const SkeletonListTile({super.key, this.hasAvatar = true});

  final bool hasAvatar;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasAvatar) ...[
              const CircleAvatar(radius: 24),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 16,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 14,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 14,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class SkeletonMapCard extends StatelessWidget {
  const SkeletonMapCard({super.key, this.height = 200});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
