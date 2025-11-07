import 'package:flutter/material.dart';

import '../../domain/entities/post.dart';
import '../../domain/usecases/get_posts.dart';
import '../../domain/usecases/create_post.dart';

class PostsProvider with ChangeNotifier {
  final GetPosts getPosts;
  final CreatePost createPost;

  PostsProvider({required this.getPosts, required this.createPost});

  List<Post> _posts = [];
  bool _loading = false;
  String? _error;

  List<Post> get posts => _posts;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> loadPosts() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _posts = await getPosts();
    } catch (e) {
      _error = e.toString();
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> addPost(Post post) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final created = await createPost(post);
      _posts.insert(0, created);
    } catch (e) {
      _error = e.toString();
    }
    _loading = false;
    notifyListeners();
  }
}
