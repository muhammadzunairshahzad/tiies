import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tiie/provider/post_provider.dart';
import 'package:tiie/provider/posts_feeds_screen.dart';
import 'package:tiie/provider/settings_provider.dart';
import 'package:tiie/provider/theme_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    /// ── MultiProvider ──────────────────────────────────────────────
    /// Three providers. Nesting ChangeNotifierProvider three deep would
    /// work and would be unreadable. MultiProvider flattens it.
    /// Order matters: a provider can only depend on one ABOVE it.
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),

        // ── ChangeNotifierProxyProvider ──────────────────────────────
        // PostProvider needs a value that lives in SettingsProvider.
        //
        //   create : builds it once.
        //   update : runs again EVERY time SettingsProvider notifies.
        //
        // Reuse the existing instance (`previous!`) — returning
        // `PostProvider()` here would rebuild it from scratch on every
        // settings change and throw away the loaded posts. That mistake
        // is worth demonstrating deliberately.
        ChangeNotifierProxyProvider<SettingsProvider, PostProvider>(
          create: (_) => PostProvider()..fetchPosts(),
          update: (_, settings, previous) => previous!
            ..applySettings(
              limit: settings.postLimit,
              onlyFavorites: settings.onlyFavorites,
            ),
        ),
      ],
      // Consumer here so a theme change rebuilds MaterialApp, but the
      // providers above are created once and survive it.
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: theme.mode,
          theme: ThemeData(
            colorSchemeSeed: Colors.indigo,
            brightness: Brightness.light,
          ),
          darkTheme: ThemeData(
            colorSchemeSeed: Colors.indigo,
            brightness: Brightness.dark,
          ),
          builder: (context, child) => MediaQuery.withClampedTextScaling(
            minScaleFactor: theme.textScale,
            maxScaleFactor: theme.textScale,
            child: child!,
          ),
          home: const PostsFeedsScreen(),
        ),
      ),
    );
  }
}
