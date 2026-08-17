import 'package:flutter/foundation.dart';
import '../model/book_page.dart';
import '../model/book_repository.dart';

class BookPagesViewModel extends ChangeNotifier {
  final BookRepository repository;

  BookPagesViewModel({required this.repository});

  bool _isLoading = false;
  String? _error;
  int? _currentBookId;
  String _query = '';
  List<BookPage> _pages = const [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  int? get currentBookId => _currentBookId;
  List<BookPage> get pages => _pages;
  String get query => _query;

  List<BookPage> get filteredPages {
    if (_query.trim().isEmpty) return _pages;
    final String q = _query.toLowerCase();
    return _pages
        .where((page) {
          return page.title.toLowerCase().contains(q) ||
              page.description.toLowerCase().contains(q) ||
              page.content.toLowerCase().contains(q);
        })
        .toList(growable: false);
  }

  Future<void> loadBook(int bookId) async {
    if (_currentBookId == bookId && _pages.isNotEmpty) return;
    _currentBookId = bookId;
    _isLoading = true;
    _error = null;
    _query = '';
    notifyListeners();

    try {
      _pages = await repository.getBookPages(bookId);
    } catch (e) {
      _error = 'Failed to load book pages';
      _pages = const [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  Future<BookPage?> loadAndGetPage(int bookId, int pageId) async {
    if (_currentBookId != bookId || _pages.isEmpty) {
      await loadBook(bookId);
    }
    try {
      return _pages.firstWhere((page) => page.id == pageId);
    } catch (_) {
      return null;
    }
  }
}
