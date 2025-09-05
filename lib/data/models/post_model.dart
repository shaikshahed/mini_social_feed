import '../../domain/entities/post.dart';
import 'user_model.dart';

class PostModel {
  final int id;
  final int userId;
  final String title;
  final String body;

  PostModel({required this.id, required this.userId, required this.title, required this.body});

  factory PostModel.fromJson(Map<String, dynamic> j) => PostModel(
    id: j['id'] as int,
    userId: j['userId'] as int,
    title: j['title'] as String? ?? '',
    body: j['body'] as String? ?? '',
  );
}

class FeedItemModel {
  final PostModel post;
  final UserModel user;
  final String? mediaUrl;
  final MediaType mediaType;
  final DateTime createdAt;
  final int likeCount;
  final int commentCount;
  final bool liked;

  FeedItemModel({
    required this.post,
    required this.user,
    required this.mediaUrl,
    required this.mediaType,
    required this.createdAt,
    required this.likeCount,
    required this.commentCount,
    required this.liked,
  });

  PostEntity toEntity() => PostEntity(
    id: post.id,
    user: user.toEntity(),
    content: (post.body.length > 200) ? post.body.substring(0,200) : post.body,
    mediaUrl: mediaUrl,
    mediaType: mediaType,
    createdAt: createdAt,
    likeCount: likeCount,
    commentCount: commentCount,
    liked: liked,
  );

  Map<String, dynamic> toCache() => {
    'id': post.id,
    'user': {'id': user.id, 'name': user.name, 'username': user.username},
    'content': (post.body.length > 200) ? post.body.substring(0,200) : post.body,
    'mediaUrl': mediaUrl,
    'mediaType': mediaType.name,
    'createdAt': createdAt.toIso8601String(),
    'likeCount': likeCount,
    'commentCount': commentCount,
    'liked': liked,
  };

  factory FeedItemModel.fromCache(Map<String, dynamic> m) {
    final user = UserModel(id: m['user']['id'], name: m['user']['name'], username: m['user']['username']);
    return FeedItemModel(
      post: PostModel(id: m['id'], userId: user.id, title: '', body: m['content'] ?? ''),
      user: user,
      mediaUrl: m['mediaUrl'],
      mediaType: (m['mediaType'] == 'video') ? MediaType.video : (m['mediaType'] == 'image' ? MediaType.image : MediaType.none),
      createdAt: DateTime.tryParse(m['createdAt'] ?? '') ?? DateTime.now(),
      likeCount: m['likeCount'] ?? 0,
      commentCount: m['commentCount'] ?? 0,
      liked: m['liked'] ?? false,
    );
  }
}
