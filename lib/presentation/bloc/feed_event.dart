import '../../domain/entities/post.dart';

abstract class FeedEvent {}

class LoadInitial extends FeedEvent {}

class LoadMore extends FeedEvent {}

class RefreshFeed extends FeedEvent {}

class ToggleLikeEvent extends FeedEvent {
  final PostEntity post;
  ToggleLikeEvent(this.post);
}
