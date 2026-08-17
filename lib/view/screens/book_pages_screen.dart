import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/book_catalog.dart';
import '../../model/book_page.dart';
import '../../utils/localization/app_localizations.dart';
import '../../viewmodel/book_pages_viewmodel.dart';
import '../../viewmodel/book_user_viewmodel.dart';
import '../routes/app_routes.dart';
import '../routes/route_args.dart';
import '../widgets/responsive_padding.dart';

class BookPagesScreen extends StatefulWidget {
  final BookInfo book;

  const BookPagesScreen({super.key, required this.book});

  @override
  State<BookPagesScreen> createState() => _BookPagesScreenState();
}

class _BookPagesScreenState extends State<BookPagesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<BookPagesViewModel>().loadBook(widget.book.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookPagesViewModel>();
    final bookUser = context.watch<BookUserViewModel>();
    final t = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t.t(widget.book.titleKey)), centerTitle: true),
      body: ResponsivePadding(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: t.t('search_hint'),
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: provider.setQuery,
            ),
            const SizedBox(height: 12),
            Expanded(child: _buildBody(context, provider, bookUser)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    BookPagesViewModel provider,
    BookUserViewModel bookUser,
  ) {
    final t = AppLocalizations.of(context);
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null) {
      return Center(child: Text(provider.error!));
    }
    final List<BookPage> pages = provider.filteredPages;
    if (pages.isEmpty) {
      return Center(child: Text(t.t('no_results')));
    }
    return ListView.separated(
      itemCount: pages.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final BookPage page = pages[index];

        final bool isBookmarked = bookUser.isBookmarked(
          widget.book.id,
          page.id,
        );
        return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          child: ListTile(
            title: Text(
              page.title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(page.description),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                const SizedBox(width: 6),
                const Icon(Icons.chevron_left),
              ],
            ),
            onTap: () {
              Navigator.of(context).pushNamed(
                AppRoutes.bookPageDetail,
                arguments: BookPageDetailArgs(
                  bookId: widget.book.id,
                  page: page,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
