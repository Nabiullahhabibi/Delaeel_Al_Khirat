import 'package:shared_preferences/shared_preferences.dart';

class BookUserRepository {
  static const String _bookmarksKey = 'bookmarks';
  static const String _lastReadBookIdKey = 'last_read_book_id';
  static const String _lastReadPageIdKey = 'last_read_page_id';

  final SharedPreferences prefs;

  BookUserRepository({required this.prefs});

  Set<String> loadBookmarks() {
    return prefs.getStringList(_bookmarksKey)?.toSet() ?? <String>{};
  }

  Future<void> saveBookmarks(Set<String> bookmarks) async {
    await prefs.setStringList(_bookmarksKey, bookmarks.toList(growable: false));
  }

  int? loadLastReadBookId() => prefs.getInt(_lastReadBookIdKey);

  int? loadLastReadPageId() => prefs.getInt(_lastReadPageIdKey);

  Future<void> saveLastRead({required int bookId, required int pageId}) async {
    await prefs.setInt(_lastReadBookIdKey, bookId);
    await prefs.setInt(_lastReadPageIdKey, pageId);
  }
}
