

// TODO: Implementasi lengkap termasuk upload foto dan geocoding

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/extensions/lat_lng_ext.dart';
import '../../../core/widgets/app_button.dart';
import 'watchpoint_provider.dart';

class PinFormSheet extends ConsumerStatefulWidget {
  const PinFormSheet({super.key, required this.location});

  final LatLng location;

  @override
  ConsumerState<PinFormSheet> createState() => _PinFormSheetState();
}

class _PinFormSheetState extends ConsumerState<PinFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _aliasCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _aliasCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // TODO: Implementasi






    setState(() => _isLoading = false);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: cs.onSurfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Tambah Titik Pantau',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '📍 ${widget.location.toShortString()}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onSurfaceVariant,
                fontFamily: 'monospace',
              ),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: _aliasCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Lokasi *',
                prefixIcon: Icon(Icons.label_outline),
                hintText: 'mis. "Hutan Gambut Blok C"',
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Nama wajib diisi';
                return null;
              },
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _descriptionCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Deskripsi (opsional)',
                prefixIcon: Icon(Icons.description_outlined),
                hintText: 'Kondisi yang terlihat, dugaan masalah, dll.',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 8),

            // TODO: Tambahkan image picker untuk foto lapangan
            OutlinedButton.icon(
              onPressed: () {
                // TODO: Implementasi image picker
              },
              icon: const Icon(Icons.camera_alt_outlined),
              label: const Text('Tambah Foto (opsional)'),
            ),
            const SizedBox(height: 20),

            AppButton(
              label: 'Simpan Titik Pantau',
              onPressed: _handleSubmit,
              semanticLabel: 'Simpan titik pantau baru di lokasi yang dipilih',
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}
