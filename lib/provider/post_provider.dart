import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:tiie/provider/posts_model.dart';

class PostProvider extends ChangeNotifier {
  List<PostsModel> _posts = [];
  bool _isLoading = false;
  String? errorMessage;
  String _searchQuery = '';

  // ── Fed in by SettingsProvider through ChangeNotifierProxyProvider ──
  int _limit = 15;
  bool _onlyFavorites = false;

  // Public Getters
  bool get isLoading => _isLoading;
  int get limit => _limit;
  bool get onlyFavorites => _onlyFavorites;
  int get totalCount => _posts.length;
  int get favoriteCount =>
      _posts.where((dataInList) => dataInList.isFavorite).length;

  /// Filtered list based on search query
  List<PostsModel> get posts {
    var list = _posts;
    if (_onlyFavorites) {
      list = list.where((p) => p.isFavorite).toList();
    }
    if (_searchQuery.isEmpty) return list;
    return list
        .where(
          (p) => p.title.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  /// First post's id, or null when the list is empty. Used by the Rebuild Lab.
  int? get firstPostId => _posts.isEmpty ? null : _posts.first.id;

  /// Look a post up by id from the FULL list, never the filtered one.
  ///
  /// The detail screen used to call `posts.firstWhere(...)`. That reads the
  /// *filtered* getter, so as soon as a filter hid the post the screen threw
  /// a StateError. Searching an unfiltered source is the fix.
  PostsModel? postById(int id) {
    for (final p in _posts) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// Called by ChangeNotifierProxyProvider whenever SettingsProvider changes.
  ///
  /// Note what it does NOT do: call notifyListeners() blindly. ProxyProvider
  /// already rebuilds dependants, and notifying during a build throws.
  void applySettings({required int limit, required bool onlyFavorites}) {
    final limitChanged = limit != _limit;
    _limit = limit;
    _onlyFavorites = onlyFavorites;
    if (limitChanged) {
      fetchPosts(); // a new limit means a genuinely different request
    }
  }

  /// Test-only seam so widget tests can run without hitting the network.
  @visibleForTesting
  void seed(List<PostsModel> posts) {
    _posts = posts;
    _isLoading = false;
  }

  Future<void> fetchPosts() async {
    _isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse(
          'https://jsonplaceholder.typicode.com/posts?_limit=$_limit',
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> rawList = jsonDecode(response.body);
        _posts = rawList.map((json) => PostsModel.fromJson(json)).toList();
      } else {
        errorMessage = 'Server Error: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage = 'Network error. Please check your connection.';
    } finally {
      _isLoading = false;
      notifyListeners();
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
