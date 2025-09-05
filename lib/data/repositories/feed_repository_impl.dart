import 'dart:math';
import '../api/api_client.dart';
import '../cache/hive_cache.dart';
import '../models/user_model.dart';
import '../models/post_model.dart';
import '../models/comment_model.dart';
import '../../domain/repositories/feed_repository.dart';
import '../../domain/entities/post.dart';
import '../../domain/entities/comment.dart';

class FeedRepositoryImpl implements FeedRepository {
  final ApiClient api;
  final HiveCache cache;
  FeedRepositoryImpl(this.api, this.cache);

  @override
  Future<List<PostEntity>> getPosts({required int page, required int limit}) async {
    final cached = cache.getFeedPage(page);   //cache
    if (cached.isNotEmpty) {
      return cached.map((e) => FeedItemModel.fromCache(e).toEntity()).toList();
    }

    final start = (page - 1) * limit;
    final postsJson = await api.getJsonList('https://jsonplaceholder.typicode.com/posts?_start=$start&_limit=$limit');
    final usersJson = await api.getJsonList('https://jsonplaceholder.typicode.com/users');

    final users = {for (var u in usersJson) (u['id'] as int): UserModel.fromJson(u)};

    final rnd = Random(page); 
    final items = <FeedItemModel>[];

    for (final p in postsJson) {
      final post = PostModel.fromJson(p);
      final user = users[post.userId] ?? UserModel(id: 0, name: "User", username: "user");
      final videoUrls = <String>[
        // "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
        // "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4", // short
        "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4", // short
      ];

      final isVideo = rnd.nextBool();
      final mediaUrl = isVideo
          ? videoUrls[post.id % videoUrls.length] 
          : "https://picsum.photos/seed/${post.id}/600/800";

      final mediaType = isVideo ? MediaType.video : MediaType.image;

      final createdAt = DateTime.now().subtract(Duration(hours: rnd.nextInt(72)));
      final likeCount = rnd.nextInt(500);
      final commentCount = rnd.nextInt(120);

      items.add(FeedItemModel(
        post: post,
        user: user,
        mediaUrl: mediaUrl,
        mediaType: mediaType,
        createdAt: createdAt,
        likeCount: likeCount,
        commentCount: commentCount,
        liked: rnd.nextBool() && rnd.nextBool(),
      ));
    }

    // cache
    await cache.putFeedPage(page, items.map((e) => e.toCache()).toList());
    return items.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<CommentEntity>> getComments(int postId) async {
    final commentsJson = await api.getJsonList('https://jsonplaceholder.typicode.com/posts/$postId/comments');
    return commentsJson.map((e) => CommentModel.fromJson(e).toEntity()).toList();
  }

  @override
  Future<PostEntity> toggleLike(PostEntity post) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return post.copyWith(
      liked: !post.liked,
      likeCount: post.liked ? (post.likeCount - 1) : (post.likeCount + 1),
    );
  }
}
