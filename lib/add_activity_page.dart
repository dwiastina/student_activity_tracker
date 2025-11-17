// lib/add_activity_page.dart

import 'package:flutter/material.dart';
import 'models/activity_model.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final _formKey = GlobalKey<FormState>();
  String _activityName = '';
  String _activityCategory = 'Belajar'; // Default category
  double _durationHours = 1.0; // Default duration
  bool _isCompleted = false;
  String _notes = '';

  final List<String> _categories = [
    'Belajar',
    'Ibadah',
    'Olahraga',
    'Hiburan',
    'Lainnya',
  ];

  // Fungsi untuk validasi dan menyimpan data
  void _saveActivity() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Buat objek Activity baru
      final newActivity = Activity(
        name: _activityName,
        category: _activityCategory,
        durationHours: _durationHours,
        isCompleted: _isCompleted,
        notes: _notes,
      );

      // 📌 Mengirim data ke HomePage
      Navigator.pop(context, newActivity);
    } else {
      // 📌 Validasi Gagal: Tampilkan AlertDialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('⚠️ Kesalahan Input'),
            content: const Text('Nama Aktivitas wajib diisi!'),
            actions: <Widget>[
              TextButton(
                child: const Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('➕ Tambah Aktivitas Baru'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // 🎯 Widget Interaktif: TextField (Nama Aktivitas)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nama Aktivitas',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.drive_file_rename_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama aktivitas tidak boleh kosong';
                  }
                  return null;
                },
                onSaved: (value) {
                  _activityName = value!;
                },
              ),
              const SizedBox(height: 20),

              // 🎯 Widget Interaktif: DropdownButtonFormField (Kategori)
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Kategori Aktivitas',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                initialValue: _activityCategory,
                items: _categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _activityCategory = newValue!;
                  });
                },
                onSaved: (value) {
                  _activityCategory = value!;
                },
              ),
              const SizedBox(height: 20),

              // 🎯 Widget Interaktif: Slider (Durasi)
              Text(
                'Durasi: ${_durationHours.toStringAsFixed(1)} Jam',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Slider(
                value: _durationHours,
                min: 1.0,
                max: 8.0,
                divisions: 14, // Setengah jam per divisi
                label: '${_durationHours.toStringAsFixed(1)} Jam',
                onChanged: (double value) {
                  setState(() {
                    _durationHours = value;
                  });
                },
              ),
              const SizedBox(height: 10),

              // 🎯 Widget Interaktif: SwitchListTile (Status)
              SwitchListTile(
                title: const Text('Status Aktivitas'),
                subtitle: Text(
                  _isCompleted ? 'Sudah Selesai' : 'Belum Selesai',
                ),
                value: _isCompleted,
                onChanged: (bool value) {
                  setState(() {
                    _isCompleted = value;
                  });
                },
                secondary: Icon(
                  _isCompleted ? Icons.check_circle : Icons.hourglass_empty,
                ),
              ),
              const SizedBox(height: 10),

              // 🎯 Widget Interaktif: TextField multiline (Catatan Tambahan)
              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan Tambahan (Optional)',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                onSaved: (value) {
                  _notes = value ?? '';
                },
              ),
              const SizedBox(height: 30),

              // 🎯 Widget Interaktif: ElevatedButton (Simpan)
              Center(
                child: ElevatedButton.icon(
                  onPressed: _saveActivity,
                  icon: const Icon(Icons.save),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 8.0,
                    ),
                    child: Text(
                      'Simpan Aktivitas',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
