import 'package:flutter/foundation.dart';
import '../model/book_user_repository.dart';

class BookUserViewModel extends ChangeNotifier {
  final BookUserRepository repository;

  BookUserViewModel({required this.repository});

  Set<String> _bookmarks = <String>{};
  int? _lastReadBookId;
  int? _lastReadPageId;

  Set<String> get bookmarks => _bookmarks;
  int? get lastReadBookId => _lastReadBookId;
  int? get lastReadPageId => _lastReadPageId;

  Future<void> load() async {
    _bookmarks = repository.loadBookmarks();
    _lastReadBookId = repository.loadLastReadBookId();
    _lastReadPageId = repository.loadLastReadPageId();
    notifyListeners();
  }

  bool isBookmarked(int bookId, int pageId) {
    return _bookmarks.contains(_key(bookId, pageId));
  }

  Future<void> toggleBookmark(int bookId, int pageId) async {
    final String key = _key(bookId, pageId);
    if (_bookmarks.contains(key)) {
      _bookmarks.remove(key);
    } else {
      _bookmarks.add(key);
    }
    await repository.saveBookmarks(_bookmarks);
    notifyListeners();
  }

  Future<void> setLastRead({required int bookId, required int pageId}) async {
    _lastReadBookId = bookId;
    _lastReadPageId = pageId;
    await repository.saveLastRead(bookId: bookId, pageId: pageId);
    notifyListeners();
  }

  String _key(int bookId, int pageId) => '$bookId:$pageId';
}
