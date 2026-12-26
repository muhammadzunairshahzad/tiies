import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tiie/provider/post_provider.dart';
import 'package:tiie/provider/settings_provider.dart';
import 'package:tiie/provider/theme_provider.dart';

/// Proves MultiProvider and ProxyProvider are doing real work.
///
/// Change the limit here and the feed refetches — without this screen ever
/// touching PostProvider. SettingsProvider changes, ProxyProvider notices,
/// and pushes the new value into PostProvider. That is the whole pattern.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final theme = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _Head('ThemeProvider'),
          SwitchListTile(
            title: const Text('Dark mode'),
            subtitle: const Text('A provider with no dependencies'),
            value: theme.isDark,
            onChanged: (_) => context.read<ThemeProvider>().toggleDark(),
          ),
          ListTile(
            title: const Text('Text size'),
            subtitle: Slider(
              value: theme.textScale,
              min: 0.8,
              max: 1.6,
              divisions: 8,
              label: theme.textScale.toStringAsFixed(1),
              onChanged: (v) => context.read<ThemeProvider>().setTextScale(v),
            ),
          ),
          const Divider(height: 28),
          const _Head('SettingsProvider  →  PostProvider (ProxyProvider)'),
          ListTile(
            title: const Text('How many posts to fetch'),
            subtitle: Text('Currently: ${settings.postLimit}'),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              children: [5, 15, 30, 50].map((n) {
                return ChoiceChip(
                  label: Text('$n'),
                  selected: settings.postLimit == n,
                  onSelected: (_) =>
                      context.read<SettingsProvider>().setPostLimit(n),
                );
              }).toList(),
            ),
          ),
          SwitchListTile(
            title: const Text('Show only favourites'),
            value: settings.onlyFavorites,
            onChanged: (_) =>
                context.read<SettingsProvider>().toggleOnlyFavorites(),
          ),
          const Divider(height: 28),
          const _Head('Proof the proxy fired'),
          // Reads PostProvider — but nothing here wrote to it directly.
          Consumer<PostProvider>(
            builder: (context, posts, _) => ListTile(
              leading: const Icon(Icons.sync, color: Colors.green),
              title: Text('PostProvider limit is now ${posts.limit}'),
              subtitle: Text(
                posts.isLoading
                    ? 'refetching…'
                    : 'loaded ${posts.totalCount} posts',
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Nothing on this screen calls PostProvider.setLimit(). '
              'SettingsProvider changed, ChangeNotifierProxyProvider saw it, '
              'and pushed the value across. Remove the proxy from main.dart '
              'and this line stops updating — try it.',
              style: TextStyle(fontSize: 12.5, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

class _Head extends StatelessWidget {
  final String text;
  const _Head(this.text);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
            color: Colors.blueGrey,
          ),
        ),
      );
}
