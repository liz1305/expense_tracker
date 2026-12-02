import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({
    super.key,
    this.appName = 'Expense Tracker',
    this.versionName = '1.0.0',
    this.developerName = 'Morn Sokunlyza',
    this.contactEmail = 'lyza.cantwell@gmail.com',
    this.githubUrl = 'https://github.com/liz1305',
  });

  final String appName;
  final String versionName;
  final String developerName;
  final String contactEmail;
  final String githubUrl;

  static const _features = <_Feature>[
    _Feature(Icons.account_balance_wallet, 'Track expenses',
        'Log what you spend in a few taps.'),
    _Feature(Icons.category, 'Categories',
        'Organize spending by food, transport, bills and more.'),
    _Feature(Icons.bar_chart, 'Summaries',
        'See where your money goes each week or month.'),
    _Feature(Icons.savings, 'Stay on budget',
        'Keep an eye on your spending habits over time.'),
  ];

  void _copy(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            // App identity
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(Icons.account_balance_wallet,
                  size: 44, color: colors.onPrimaryContainer),
            ),
            const SizedBox(height: 16),
            Text(appName, style: theme.textTheme.headlineMedium),
            Text(
              'Version $versionName',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            Text(
              'A simple app to record your daily spending and understand where your money goes.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),

            // Features
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Features', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 12),
                    for (final f in _features)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Icon(f.icon, color: colors.primary),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(f.title,
                                      style: theme.textTheme.bodyLarge),
                                  Text(
                                    f.description,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                        color: colors.onSurfaceVariant),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Developer
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Developer', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(developerName,
                              style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    ListTile(
                      leading: const Icon(Icons.email_outlined),
                      title: const Text('Email'),
                      subtitle: Text(contactEmail),
                      onTap: () => _copy(context, contactEmail),
                    ),
                    ListTile(
                      leading: const Icon(Icons.code),
                      title: const Text('GitHub'),
                      subtitle: Text(githubUrl),
                      onTap: () => _copy(context, githubUrl),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Made with care as a school project.',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _Feature {
  const _Feature(this.icon, this.title, this.description);
  final IconData icon;
  final String title;
  final String description;
}