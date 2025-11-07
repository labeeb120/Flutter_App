import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post_model.dart';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> fetchPosts();
  Future<PostModel> createPost(PostModel post);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final http.Client client;
  PostRemoteDataSourceImpl({required this.client});

  static const baseUrl = 'https://jsonplaceholder.typicode.com';

  @override
  Future<List<PostModel>> fetchPosts() async {
    final response = await client.get(Uri.parse('$baseUrl/posts'));
    if (response.statusCode == 200) {
      return PostModel.fromJsonList(response.body);
    } else {
      throw Exception('Failed to load posts');
    }
  }

  @override
  Future<PostModel> createPost(PostModel post) async {
    final response = await client.post(
      Uri.parse('$baseUrl/posts'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: json.encode(post.toJson()),
    );

    if (response.statusCode == 201) {
      return PostModel.fromJson(json.decode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to create post');
    }
  }
}
