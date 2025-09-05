import '../entities/post.dart';
import '../entities/comment.dart';

abstract class FeedRepository {
  Future<List<PostEntity>> getPosts({required int page, required int limit});
  Future<List<CommentEntity>> getComments(int postId);
  Future<PostEntity> toggleLike(PostEntity post);
}
