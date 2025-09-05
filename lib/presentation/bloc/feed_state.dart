import '../../domain/entities/post.dart';

class FeedState {
  final List<PostEntity> posts;
  final bool loading;
  final bool loadingMore;
  final bool hasMore;
  final int page;

  FeedState({
    required this.posts,
    required this.loading,
    required this.loadingMore,
    required this.hasMore,
    required this.page,
  });

  factory FeedState.initial() => FeedState(
    posts: const [],
    loading: true,
    loadingMore: false,
    hasMore: true,
    page: 1,
  );

  FeedState copyWith({
    List<PostEntity>? posts,
    bool? loading,
    bool? loadingMore,
    bool? hasMore,
    int? page,
  }) => FeedState(
    posts: posts ?? this.posts,
    loading: loading ?? this.loading,
    loadingMore: loadingMore ?? this.loadingMore,
    hasMore: hasMore ?? this.hasMore,
    page: page ?? this.page,
  );
}
