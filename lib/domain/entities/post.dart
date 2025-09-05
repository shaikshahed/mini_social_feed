import 'package:mini_social_feed/domain/entities/user.dart';

enum MediaType { none, image, video }

class PostEntity {
  final int id;
  final UserEntity user;
  final String content;
  final String? mediaUrl;
  final MediaType mediaType;
  final DateTime createdAt;
  final int likeCount;
  final int commentCount;
  final bool liked;

  const PostEntity({
    required this.id,
    required this.user,
    required this.content,
    required this.mediaUrl,
    required this.mediaType,
    required this.createdAt,
    required this.likeCount,
    required this.commentCount,
    required this.liked,
  });

  PostEntity copyWith({
    int? likeCount,
    int? commentCount,
    bool? liked,
  }) {
    return PostEntity(
      id: id,
      user: user,
      content: content,
      mediaUrl: mediaUrl,
      mediaType: mediaType,
      createdAt: createdAt,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      liked: liked ?? this.liked,
    );
  }
}
