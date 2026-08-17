import 'package:flutter/material.dart';
import '../../utils/localization/app_localizations.dart';
import '../widgets/responsive_padding.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(t.t('about_us')), centerTitle: true),
      body: ResponsivePadding(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                /// App Icon
                CircleAvatar(
                  radius: 48,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.menu_book_rounded,
                    size: 48,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),

                const SizedBox(height: 16),

                /// App Name
                Text(
                  t.t('app_title'),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                Text(
                  t.t('about_tagline'),
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                _InfoCard(
                  title: t.t('about_app_title'),
                  content: t.t('about_app_desc'),
                ),

                const SizedBox(height: 16),
                _InfoCard(
                  title: t.t('developer_title'),
                  contentWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.t('developer_desc'),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),

                      _ContactTile(
                        icon: Icons.email_outlined,
                        text: "nabiullahhabibikdr@gmail.com",
                      ),

                      const SizedBox(height: 12),

                      _ContactTile(
                        icon: Icons.phone_outlined,
                        text: "+93 707 130 885",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // _InfoCard(title: t.t('version'), content: "1.0.0"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String? content;
  final Widget? contentWidget;

  const _InfoCard({required this.title, this.content, this.contentWidget});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            contentWidget ??
                Text(
                  content ?? '',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
          ],
        ),
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactTile({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withOpacity(0.4),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: colors.primary),
          const SizedBox(width: 12),

          /// Force LTR for email & phone
          Expanded(
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.start,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
