class Note {
  final String id;
  final String title;
  final String content;

  Note({required this.id, required this.title, required this.content});

  factory Note.fromJson(Map<String, dynamic> map) {
    return Note(
      id: map['id'].toString(),
      title: map['name'] ?? 'No Title', // Disesuaikan dengan respon reqres.in
      content: map['color'] ?? 'No Content',
    );
  }
}