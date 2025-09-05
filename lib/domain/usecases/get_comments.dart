import '../entities/comment.dart';
import '../repositories/feed_repository.dart';

class GetCommentsUseCase {
  final FeedRepository repo;
  GetCommentsUseCase(this.repo);

  Future<List<CommentEntity>> call(int postId) => repo.getComments(postId);
}
