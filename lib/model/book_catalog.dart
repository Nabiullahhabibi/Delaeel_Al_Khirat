class BookInfo {
  final int id;
  final String titleKey;
  final String subtitleKey;

  const BookInfo({
    required this.id,
    required this.titleKey,
    required this.subtitleKey,
  });
}

class BookCatalog {
  static const List<BookInfo> books = [
    BookInfo(id: 1, titleKey: 'book1_title', subtitleKey: 'book1_subtitle'),
    BookInfo(id: 2, titleKey: 'book2_title', subtitleKey: 'book2_subtitle'),
  ];
}
