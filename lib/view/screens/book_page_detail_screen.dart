import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/book_page.dart';
import '../../utils/localization/app_localizations.dart';
import '../../viewmodel/book_reading_settings_viewmodel.dart';
import '../../viewmodel/book_user_viewmodel.dart';
import '../widgets/font_controls.dart';
import '../widgets/responsive_padding.dart';

class BookPageDetailScreen extends StatefulWidget {
  final int bookId;
  final BookPage page;

  const BookPageDetailScreen({
    super.key,
    required this.bookId,
    required this.page,
  });

  @override
  State<BookPageDetailScreen> createState() => _BookPageDetailScreenState();
}

class _BookPageDetailScreenState extends State<BookPageDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<BookUserViewModel>().setLastRead(
        bookId: widget.bookId,
        pageId: widget.page.id,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bookUser = context.watch<BookUserViewModel>();
    final readingSettings = context.watch<BookReadingSettingsViewModel>();

    final bool isBookmarked = bookUser.isBookmarked(
      widget.bookId,
      widget.page.id,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.page.title),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => _openReadingSettings(context),
            icon: const Icon(Icons.tune_rounded),
            tooltip: AppLocalizations.of(context).t('reading_settings'),
          ),
          IconButton(
            onPressed: () {
              bookUser.toggleBookmark(widget.bookId, widget.page.id);
            },
            icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      body: ResponsivePadding(
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Text(
                widget.page.content,
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.8,
                  fontSize: 18 * readingSettings.fontScale,
                  // Book content needs sufficient contrast against the dark
                  // reading surface, regardless of the saved light-mode color.
                  color: isDarkMode ? Colors.white : readingSettings.textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openReadingSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final readingSettings = context.watch<BookReadingSettingsViewModel>();
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: 20 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context).t('reading_settings'),
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FontControls(
                fontScale: readingSettings.fontScale,
                onFontScaleChanged: readingSettings.setFontScale,
                textColor: readingSettings.textColor,
                onTextColorChanged: readingSettings.setTextColor,
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(AppLocalizations.of(context).t('done')),
              ),
            ],
          ),
        );
      },
    );
  }
}
