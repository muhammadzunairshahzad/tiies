import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tiie/provider/post_provider.dart';
import 'package:tiie/provider/posts_details_screen.dart';
import 'package:tiie/provider/rebuild_lab_screen.dart';
import 'package:tiie/provider/settings_screen.dart';

class PostsFeedsScreen extends StatelessWidget {
  const PostsFeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /// context.watch listens to changes and rebuilds when notifyListeners() runs
    final provider = context.watch<PostProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Feed'),
        actions: [
          IconButton(
            tooltip: 'Rebuild Lab',
            icon: const Icon(Icons.science_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RebuildLabScreen()),
            ),
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              // Consumer instead of the screen-wide `provider` variable:
              // only this badge rebuilds when the favourite count changes.
              child: Consumer<PostProvider>(
                builder: (context, p, child) => Badge(
                  label: Text('${p.favoriteCount}'),
                  child: child!,
                ),
                child: const Icon(Icons.favorite, color: Colors.red),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search posts...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),

              /// context.read calls a method without rebuilding the TextField
              onChanged: (value) =>
                  context.read<PostProvider>().updateSearch(value),
            ),
          ),

          Expanded(child: _buildList(context, provider)),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, PostProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              provider.errorMessage!,
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => context.read<PostProvider>().fetchPosts(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: provider.posts.length,
      itemBuilder: (context, index) {
        final post = provider.posts[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: ListTile(
            title: Text(
              post.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              post.body,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: IconButton(
              icon: Icon(
                post.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: post.isFavorite ? Colors.red : null,
              ),
              onPressed: () =>
                  context.read<PostProvider>().toggleFavorite(post.id),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PostsDetailScreen(postId: post.id),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
