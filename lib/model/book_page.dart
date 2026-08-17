class BookPage {
  final int id;
  final String title;
  final String description;
  final String content;

  const BookPage({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
  });

  factory BookPage.fromJson(Map<String, dynamic> json) {
    return BookPage(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      content: json['content'] as String,
    );
  }
}
