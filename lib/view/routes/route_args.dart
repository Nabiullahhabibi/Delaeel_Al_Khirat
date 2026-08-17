import '../../model/book_catalog.dart';
import '../../model/book_page.dart';

class BookPagesArgs {
  final BookInfo book;

  const BookPagesArgs({required this.book});
}

class BookPageDetailArgs {
  final int bookId;
  final BookPage page;

  const BookPageDetailArgs({required this.bookId, required this.page});
}
