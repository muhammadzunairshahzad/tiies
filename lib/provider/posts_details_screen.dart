import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tiie/provider/post_provider.dart';

class PostsDetailScreen extends StatelessWidget {
  final int postId;
  const PostsDetailScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    print(postId);

    /// Finds the live post from Provider so favorite status stays synced!
    final post = context.watch<PostProvider>().posts.firstWhere(
      (p) => p.id == postId,
    );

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
