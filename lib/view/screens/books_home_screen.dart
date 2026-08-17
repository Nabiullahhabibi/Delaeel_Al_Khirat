import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/book_catalog.dart';
import '../../utils/localization/app_localizations.dart';
import '../../viewmodel/book_pages_viewmodel.dart';
import '../../viewmodel/book_user_viewmodel.dart';
import '../routes/app_routes.dart';
import '../routes/route_args.dart';
import '../widgets/responsive_padding.dart';

class BooksHomeScreen extends StatelessWidget {
  const BooksHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final bookUser = context.watch<BookUserViewModel>();
    final bookPages = context.read<BookPagesViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          t.t('books'),
          // style: Theme.of(
          //   context,
          // ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ResponsivePadding(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _BookCard(
                    book: BookCatalog.books[0],
                    colors: colors,
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.bookPages,
                        arguments: BookPagesArgs(book: BookCatalog.books[0]),
                      );
                    },
                  ),
                  _BookCard(
                    book: BookCatalog.books[1],
                    colors: colors,
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.bookPages,
                        arguments: BookPagesArgs(book: BookCatalog.books[1]),
                      );
                    },
                  ),
                ],
              ),
            ),
            if (bookUser.lastReadBookId != null &&
                bookUser.lastReadPageId != null) ...[
              const SizedBox(height: 8),
              Divider(
                height: 16,
                thickness: 1,
                color: colors.outlineVariant.withOpacity(0.6),
              ),
              Card(
                elevation: 0,
                color: colors.primaryContainer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: colors.outlineVariant),
                ),
                child: ListTile(
                  title: Text(
                    t.t('resume_reading'),
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${_bookTitle(context, bookUser.lastReadBookId!)} - ${t.t('page')} ${bookUser.lastReadPageId}',
                  ),
                  trailing: const Icon(Icons.play_arrow),
                  onTap: () async {
                    final int bookId = bookUser.lastReadBookId!;
                    final int pageId = bookUser.lastReadPageId!;
                    final page = await bookPages.loadAndGetPage(bookId, pageId);
                    if (!context.mounted || page == null) return;
                    Navigator.of(context).pushNamed(
                      AppRoutes.bookPageDetail,
                      arguments: BookPageDetailArgs(bookId: bookId, page: page),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _bookTitle(BuildContext context, int bookId) {
    final t = AppLocalizations.of(context);
    final book = BookCatalog.books.firstWhere((book) => book.id == bookId);
    return t.t(book.titleKey);
  }
}

class _BookCard extends StatelessWidget {
  const _BookCard({
    required this.book,
    required this.colors,
    required this.onTap,
  });

  final dynamic book;
  final ColorScheme colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.center,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child:
          // AspectRatio(
          //   aspectRatio: 1.2,
          //   child:
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                // Positioned.fill(
                //   child: BackdropFilter(
                //     filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                //     child: const SizedBox(),
                //   ),
                // ),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onTap,
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            colors.primary.withOpacity(0.18),
                            colors.secondary.withOpacity(0.12),
                            colors.surface.withOpacity(0.14),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: colors.outlineVariant.withOpacity(0.7),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: colors.primary.withOpacity(0.18),
                            blurRadius: 28,
                            spreadRadius: 2,
                            offset: const Offset(0, 12),
                          ),
                          BoxShadow(
                            color: colors.secondary.withOpacity(0.10),
                            blurRadius: 48,
                            spreadRadius: 6,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SizedBox(
                          width: 240,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      colors.primary.withOpacity(0.28),
                                      colors.tertiary.withOpacity(0.28),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: colors.outlineVariant.withOpacity(
                                      0.6,
                                    ),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: colors.primary.withOpacity(0.22),
                                      blurRadius: 16,
                                      spreadRadius: 1,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.menu_book,
                                  color: colors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                t.t(book.titleKey),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                t.t(book.subtitleKey),
                                style: TextStyle(
                                  color: colors.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // ),
      ),
    );
  }
}
