class JournalEntry {
  final String title;
  final String description;
  final String date;
  final String? imagePath;

  JournalEntry({
    required this.title,
    required this.description,
    required this.date,
    this.imagePath,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'date': date,
    'imagePath': imagePath,
  };

  factory JournalEntry.fromJson(Map<String, dynamic> json) => JournalEntry(
    title: json['title'],
    description: json['description'],
    date: json['date'],
    imagePath: json['imagePath'],
  );
}
