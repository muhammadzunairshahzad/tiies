import 'package:material_ui/material_ui.dart';
import 'package:tiie/PostsFeed/posts_feed_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return
    //   ChangeNotifierProvider(
    //   create: (_) => PostProvider()..fetchPosts(),
    //   child: const MaterialApp(
    //     debugShowCheckedModeBanner: false,
    //     home: PostsFeedsScreen(),
    //   ),
    // );
    MaterialApp(debugShowCheckedModeBanner: false, home: PostsFeedScreen());
  }
}
