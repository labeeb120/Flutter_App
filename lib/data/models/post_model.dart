import 'dart:convert';

import '../../domain/entities/post.dart';

class PostModel extends Post {
  PostModel({required int id, required int userId, required String title, required String body}) : super(id: id, userId: userId, title: title, body: body);

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] as int,
      userId: json['userId'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'body': body,
    };
  }

  static List<PostModel> fromJsonList(String source) {
    final List<dynamic> data = json.decode(source) as List<dynamic>;
    return data.map((e) => PostModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
