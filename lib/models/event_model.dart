class Event {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime dateTime;
  final String location;
  final String? imagePath; // opsional jika kamu nanti pakai gambar

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.dateTime,
    required this.location,
    this.imagePath,
  });

  // Konversi ke Map untuk disimpan (misalnya di file atau database)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'dateTime': dateTime.toIso8601String(),
      'location': location,
      'imagePath': imagePath,
    };
  }

  // Konversi dari Map ke Event
  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
      id: map['id'],
      title: map['title'],
      description: map['description'] ?? '',
      category: map['category'] ?? 'Other',
      dateTime: DateTime.parse(map['dateTime']),
      location: map['location'] ?? '',
      imagePath: map['imagePath'],
    );
  }

  @override
  String toString() {
    return 'Event(title: $title, dateTime: $dateTime, category: $category)';
  }
}
