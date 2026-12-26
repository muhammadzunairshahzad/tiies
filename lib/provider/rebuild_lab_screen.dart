import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tiie/provider/post_provider.dart';
import 'package:tiie/provider/theme_provider.dart';
import 'package:tiie/provider/widgets/rebuild_counter.dart';

/// Four boxes show THE SAME NUMBER (the favourite count). They differ only in
/// HOW they read it. Press the buttons and watch which borders flash.
///
/// Teaching order: predict out loud FIRST, then press. Being wrong is the
/// point — that surprise is what makes `select` stick.
class RebuildLabScreen extends StatelessWidget {
  const RebuildLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rebuild Lab')),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: const [
          _Explainer(),
          SizedBox(height: 14),
          _WholeScreenWatch(),
          SizedBox(height: 12),
          _ConsumerBox(),
          SizedBox(height: 12),
          _SelectBox(),
          SizedBox(height: 12),
          _ConstBox(),
          SizedBox(height: 18),
          _Controls(),
        ],
      ),
    );
  }
}

class _Explainer extends StatelessWidget {
  const _Explainer();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.blueGrey.shade50,
      borderRadius: BorderRadius.circular(10),
    ),
    child: const Text(
      'Each box shows the same favourite count.\n'
      'A flashing border = that box rebuilt.\n\n'
      'Predict which boxes flash BEFORE you press a button.',
      style: TextStyle(fontSize: 13, height: 1.45),
    ),
  );
}

/// 1. context.watch — the blunt instrument

class _WholeScreenWatch extends StatelessWidget {
  const _WholeScreenWatch();

  @override
  Widget build(BuildContext context) {
    // Rebuilds on EVERY notifyListeners() in PostProvider — even a search
    // keystroke that cannot possibly change the favourite count.
    final provider = context.watch<PostProvider>();

    return RebuildCounter(
      label: 'context.watch<PostProvider>()  — rebuilds on EVERYTHING',
      child: Text(
        'Favourites: ${provider.favoriteCount}',
        style: const TextStyle(fontSize: 18),
      ),
    );
  }
}

/// 2. Consumer — narrows WHERE the rebuild happens

class _ConsumerBox extends StatelessWidget {
  const _ConsumerBox();

  @override
  Widget build(BuildContext context) {
    // Everything outside the Consumer's builder is built once and reused.
    // `child:` is the escape hatch for expensive subtrees that never change.
    return RebuildCounter(
      label: 'Consumer — only the builder reruns',
      child: Consumer<PostProvider>(
        builder: (context, provider, child) => Row(
          children: [
            child!, // built ONCE, handed back every time
            const SizedBox(width: 8),
            Text(
              '${provider.favoriteCount}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        child: const Icon(Icons.favorite, color: Colors.red),
      ),
    );
  }
}

/// 3. context.select — the scalpel. This is the lesson.

class _SelectBox extends StatelessWidget {
  const _SelectBox();

  @override
  Widget build(BuildContext context) {
    // Rebuilds ONLY when this one value changes. Typing in the search box
    // fires notifyListeners(), but favoriteCount is unchanged, so Provider
    // compares old == new and skips this widget entirely.
    final count = context.select<PostProvider, int>((p) => p.favoriteCount);

    return RebuildCounter(
      label: 'context.select — only when favoriteCount CHANGES',
      child: Text('Favourites: $count', style: const TextStyle(fontSize: 18)),
    );
  }
}

/// 4. No provider at all — the control group

class _ConstBox extends StatelessWidget {
  const _ConstBox();
  @override
  Widget build(BuildContext context) => const RebuildCounter(
    label: 'reads nothing — never rebuilds',
    child: Text('I am independent', style: TextStyle(fontSize: 18)),
  );
}

/// The buttons that prove it

class _Controls extends StatelessWidget {
  const _Controls();

  @override
  Widget build(BuildContext context) {
    // read, not watch: we are in a callback, and we do not want this
    // widget rebuilding just because it dispatches actions.
    final posts = context.read<PostProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Press these and watch the borders',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        FilledButton.tonal(
          onPressed: () => posts.updateSearch(
            DateTime.now().millisecondsSinceEpoch.toString(),
          ),
          child: const Text('1. Change search text  (count UNCHANGED)'),
        ),
        const SizedBox(height: 8),
        FilledButton.tonal(
          onPressed: () {
            final id = posts.firstPostId;
            if (id != null) posts.toggleFavorite(id);
          },
          child: const Text('2. Toggle a favourite  (count CHANGES)'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => posts.updateSearch(''),
          child: const Text('Clear search'),
        ),
        const SizedBox(height: 16),
        const Divider(),
        const Text(
          'A different provider entirely:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          icon: const Icon(Icons.dark_mode),
          label: const Text('3. Toggle dark mode (ThemeProvider)'),
          onPressed: () => context.read<ThemeProvider>().toggleDark(),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            'Expected result\n'
            '• Button 1 → watch and Consumer flash. select does NOT.\n'
            '• Button 2 → watch, Consumer AND select all flash.\n'
            '• Button 3 → none of them flash. Different provider.\n\n'
            'That is the whole argument for select in one screen.',
            style: TextStyle(fontSize: 12.5, height: 1.45),
          ),
        ),
      ],
    );
  }
}
