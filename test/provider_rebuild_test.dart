import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tiie/provider/post_provider.dart';
import 'package:tiie/provider/posts_model.dart';
import 'package:tiie/provider/theme_provider.dart';
import 'package:tiie/provider/rebuild_lab_screen.dart';
import 'package:tiie/provider/widgets/rebuild_counter.dart';

/// Proves the claim printed on the Rebuild Lab screen.
class SeededPostProvider extends PostProvider {
  SeededPostProvider() {
    seed([
      PostsModel(userId: 1, id: 1, title: 'alpha', body: 'a'),
      PostsModel(userId: 1, id: 2, title: 'beta', body: 'b'),
    ]);
  }
}

const watchLabel =
    'context.watch<PostProvider>()  — rebuilds on EVERYTHING';
const selectLabel =
    'context.select — only when favoriteCount CHANGES';

void main() {
  testWidgets('select skips rebuilds that watch cannot', (tester) async {
    final posts = SeededPostProvider();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
          ChangeNotifierProvider<PostProvider>.value(value: posts),
        ],
        child: const MaterialApp(home: RebuildLabScreen()),
      ),
    );

    final watchBefore = RebuildCounter.buildCounts[watchLabel]!;
    final selectBefore = RebuildCounter.buildCounts[selectLabel]!;

    // ── Search text changes. favoriteCount does NOT. ──
    posts.updateSearch('zzz');
    await tester.pump();

    expect(RebuildCounter.buildCounts[watchLabel], greaterThan(watchBefore),
        reason: 'watch must rebuild on any notifyListeners()');
    expect(RebuildCounter.buildCounts[selectLabel], selectBefore,
        reason: 'select must NOT rebuild when favoriteCount is unchanged');

    // ── Now the favourite count really changes. ──
    posts.toggleFavorite(1);
    await tester.pump();

    expect(RebuildCounter.buildCounts[selectLabel], greaterThan(selectBefore),
        reason: 'select MUST rebuild when favoriteCount changes');
  });
}
