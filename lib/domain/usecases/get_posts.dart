import '../entities/post.dart';
import '../repositories/feed_repository.dart';

class GetPostsUseCase {
  final FeedRepository repo;
  GetPostsUseCase(this.repo);

  Future<List<PostEntity>> call({required int page, required int limit}) {
    return repo.getPosts(page: page, limit: limit);
  }
}
