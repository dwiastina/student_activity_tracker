// lib/model/activity_model.dart

/// Model data untuk menyimpan informasi satu aktivitas.
class Activity {
  String name;
  String category;
  double durationHours; // Durasi dalam jam, menggunakan double untuk Slider
  bool isCompleted;
  String notes;

  Activity({
    required this.name,
    required this.category,
    required this.durationHours,
    this.isCompleted = false,
    this.notes = '',
  });

  // Metode bantu untuk menampilkan status
  String get statusText => isCompleted ? '✅ Selesai' : '⏳ Belum';
}
