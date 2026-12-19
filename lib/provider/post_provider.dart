import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:tiie/provider/posts_model.dart';

class PostProvider extends ChangeNotifier {
  List<PostsModel> _posts = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';

  // Public Getters
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get favoriteCount => _posts.where((p) => p.isFavorite).length;

  /// Filtered list based on search query
  List<PostsModel> get posts {
    if (_searchQuery.isEmpty) return _posts;
    return _posts
        .where(
          (p) => p.title.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  Future<void> fetchPosts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=15'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        _posts = data.map((json) => PostsModel.fromJson(json)).toList();
      } else {
        _errorMessage = 'Server Error: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Network error. Please check your connection.';
    } finally {
      _isLoading = false;
      notifyListeners();

      /// Tells UI to rebuild with data or error
    }
  }

  void toggleFavorite(int postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      _posts[index].isFavorite = !_posts[index].isFavorite;
      notifyListeners();

      /// Updates BOTH the list icon & AppBar badge automatically!
    }
  }

  void updateSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
