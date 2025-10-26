class Event {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime dateTime;
  final String location;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.dateTime,
    required this.location,
  });

  // ✅ Convert ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'dateTime': dateTime.toIso8601String(),
      'location': location,
    };
  }

  // ✅ Convert dari JSON
  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      dateTime: DateTime.parse(json['dateTime']),
      location: json['location'],
    );
  }
}
