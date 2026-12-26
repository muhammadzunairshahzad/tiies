import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tiie/provider/post_provider.dart';
import 'package:tiie/provider/posts_model.dart';

class PostsDetailScreen extends StatelessWidget {
  final int postId;
  const PostsDetailScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    /// Reads the live post from Provider so the favourite status stays synced.
    ///
    /// This used to call `posts.firstWhere(...)`, which searches the FILTERED
    /// list and throws a StateError the moment a filter hides this post.
    /// postById() searches the full list and returns null instead of throwing.
    final post = context.select<PostProvider, PostsModel?>(
      (p) => p.postById(postId),
    );

    if (post == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Post')),
        body: const Center(child: Text('This post is no longer available.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Post #${post.id}'),
        actions: [
          IconButton(
            icon: Icon(
              post.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: post.isFavorite ? Colors.red : null,
            ),
            onPressed: () =>
                context.read<PostProvider>().toggleFavorite(post.id),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(post.title, style: Theme.of(context).textTheme.headlineSmall),
            const Divider(height: 24),
            Text(post.body, style: const TextStyle(fontSize: 16, height: 1.5)),
          ],
        ),
      ),
    );
  }
}
