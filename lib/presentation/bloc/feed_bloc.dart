import 'package:bloc/bloc.dart';
import '../../domain/usecases/get_posts.dart';
import '../../domain/usecases/toggle_like.dart';
import '../../domain/entities/post.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final GetPostsUseCase getPosts;
  final ToggleLikeUseCase toggleLike;
  static const pageSize = 10;

  FeedBloc({required this.getPosts, required this.toggleLike}) : super(FeedState.initial()) {
    on<LoadInitial>(_onLoadInitial);
    on<LoadMore>(_onLoadMore);
    on<RefreshFeed>(_onRefresh);
    on<ToggleLikeEvent>(_onToggleLike);
  }

  Future<void> _onLoadInitial(LoadInitial event, Emitter<FeedState> emit) async {
    emit(state.copyWith(loading: true, page: 1, hasMore: true));
    try {
      final posts = await getPosts(page: 1, limit: pageSize);
      emit(state.copyWith(loading: false, posts: posts, page: 1, hasMore: posts.length == pageSize));
    } catch (_) {
      emit(state.copyWith(loading: false));
    }
  }

  Future<void> _onLoadMore(LoadMore event, Emitter<FeedState> emit) async {
    if (state.loadingMore || !state.hasMore) return;
    emit(state.copyWith(loadingMore: true));
    final next = state.page + 1;
    try {
      final posts = await getPosts(page: next, limit: pageSize);
      emit(state.copyWith(
        posts: [...state.posts, ...posts],
        page: next,
        hasMore: posts.length == pageSize,
        loadingMore: false,
      ));
    } catch (_) {
      emit(state.copyWith(loadingMore: false));
    }
  }

  Future<void> _onRefresh(RefreshFeed event, Emitter<FeedState> emit) async {
    add(LoadInitial());
  }

  Future<void> _onToggleLike(ToggleLikeEvent event, Emitter<FeedState> emit) async {
    // optimistic update
    final idx = state.posts.indexWhere((p) => p.id == event.post.id);
    if (idx == -1) return;
    final optimistic = event.post.copyWith(
      liked: !event.post.liked,
      likeCount: event.post.liked ? (event.post.likeCount - 1) : (event.post.likeCount + 1),
    );
    final updated = [...state.posts];
    updated[idx] = optimistic;
    emit(state.copyWith(posts: updated));

    try {
      final server = await toggleLike(event.post);
      updated[idx] = server;
      emit(state.copyWith(posts: updated));
    } catch (_) {
      // rollback on failure
      updated[idx] = event.post;
      emit(state.copyWith(posts: updated));
    }
  }
}
