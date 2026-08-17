import 'book_local_data_source.dart';
import 'book_page.dart';

class BookRepository {
  final BookLocalDataSource localDataSource;

  BookRepository({required this.localDataSource});

  Future<List<BookPage>> getBookPages(int bookId) {
    return localDataSource.loadBookPages(bookId);
  }
}
