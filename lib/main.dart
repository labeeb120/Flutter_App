import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'data/datasources/post_remote_data_source.dart';
import 'data/repositories/post_repository_impl.dart';
import 'domain/usecases/get_posts.dart';
import 'domain/usecases/create_post.dart';
import 'presentation/providers/posts_provider.dart';
import 'presentation/pages/posts_page.dart';

void main() {
  final client = http.Client();
  final remote = PostRemoteDataSourceImpl(client: client);
  final repo = PostRepositoryImpl(remoteDataSource: remote);
  final getPosts = GetPosts(repo);
  final createPost = CreatePost(repo);

  runApp(MyApp(getPosts: getPosts, createPost: createPost));
}

class MyApp extends StatelessWidget {
  final GetPosts getPosts;
  final CreatePost createPost;
  const MyApp({Key? key, required this.getPosts, required this.createPost}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PostsProvider(getPosts: getPosts, createPost: createPost),
        ),
      ],
      child: MaterialApp(
        title: 'Clean Arch Example',
        theme: ThemeData(primarySwatch: Colors.blue),
        home:  PostsPage(),
      ),
    );
  }
}
