import 'dart:convert';
import 'package:flutter/services.dart';
import 'book_page.dart';

class BookLocalDataSource {
  Future<List<BookPage>> loadBookPages(int bookId) async {
    final String raw = await rootBundle.loadString(
      'assets/json/book_$bookId.json',
    );
    final List<dynamic> data = jsonDecode(raw) as List<dynamic>;
    return data
        .map((item) => BookPage.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }
}
