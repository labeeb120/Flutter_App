import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_remote_data_source.dart';
import '../models/post_model.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Post>> fetchPosts() async {
    final models = await remoteDataSource.fetchPosts();
    return models;
  }

  @override
  Future<Post> createPost(Post post) async {
    final model = PostModel(id: post.id, userId: post.userId, title: post.title, body: post.body);
    final created = await remoteDataSource.createPost(model);
    return created;
  }
}
