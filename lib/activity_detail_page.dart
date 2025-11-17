// lib/activity_detail_page.dart

import 'package:flutter/material.dart';
import 'models/activity_model.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;

  const ActivityDetailPage({super.key, required this.activity});

  Future<void> _confirmAndDelete(BuildContext context) async {
    final bool? shouldDelete = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hapus Aktivitas?'),
          content: Text(
            'Apakah Anda yakin ingin menghapus aktivitas "${activity.name}"?',
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Batal'),
              onPressed: () => Navigator.of(context).pop(false),
            ),
            TextButton(
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        );
      },
    );

    if (!context.mounted) return;

    if (shouldDelete == true) {
      Navigator.pop(context, 'delete');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Aktivitas'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Judul aktivitas
            Text(
              activity.name,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const Divider(height: 30),

            // ✅ Sudah disesuaikan dengan model
            _buildDetailRow(
              context,
              icon: Icons.category,
              label: 'Kategori',
              value: activity.category,
            ),
            _buildDetailRow(
              context,
              icon: Icons.timer,
              label: 'Durasi (Jam)',
              value: activity.durationHours.toString(),
            ),
            _buildDetailRow(
              context,
              icon: Icons.task_alt,
              label: 'Status',
              value: activity.statusText,
            ),
            _buildDetailRow(
              context,
              icon: Icons.note,
              label: 'Catatan',
              value: activity.notes.isEmpty ? '-' : activity.notes,
            ),

            const SizedBox(height: 40),

            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali ke Daftar'),
              ),
            ),
            const SizedBox(height: 10),

            Center(
              child: TextButton.icon(
                onPressed: () => _confirmAndDelete(context),
                icon: const Icon(Icons.delete_forever, color: Colors.red),
                label: const Text(
                  'Hapus Aktivitas',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: color ?? Theme.of(context).colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.titleSmall),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: color ?? Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
