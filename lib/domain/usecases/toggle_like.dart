import '../entities/post.dart';
import '../repositories/feed_repository.dart';

class ToggleLikeUseCase {
  final FeedRepository repo;
  ToggleLikeUseCase(this.repo);

  Future<PostEntity> call(PostEntity post) => repo.toggleLike(post);
}
