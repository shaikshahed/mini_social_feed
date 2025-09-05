import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/connectivity_cubit.dart';
import '../../core/theme.dart';
import '../../data/api/api_client.dart';
import '../../data/cache/hive_cache.dart';
import '../../data/repositories/feed_repository_impl.dart';
import '../../domain/usecases/get_comments.dart';
import '../../domain/usecases/get_posts.dart';
import '../../domain/usecases/toggle_like.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import '../bloc/feed_state.dart';
import '../widgets/post_card.dart';
import '../../domain/entities/post.dart';
import '../widgets/comment_sheet.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  final controller = ScrollController();
  late final GetCommentsUseCase _getComments;

  @override
  void initState() {
    super.initState();
    final repo = FeedRepositoryImpl(ApiClient(), HiveCache());
    _getComments = GetCommentsUseCase(repo);
    context.read<FeedBloc>().add(LoadInitial());
    controller.addListener(() {
      if (controller.position.pixels > controller.position.maxScrollExtent - 400) {
        context.read<FeedBloc>().add(LoadMore());
      }
    });
  }

  Future<void> _refresh() async {
    context.read<FeedBloc>().add(RefreshFeed());
  }

  Future<void> _showComments(PostEntity post) async {
    final comments = await _getComments(post.id);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.75),
      builder: (_) => CommentSheet(comments: comments),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mini Social Feed')),
      body: Column(
        children: [
          BlocBuilder<ConnectivityCubit, NetStatus>(
            builder: (context, status) {
              if (status == NetStatus.offline) {
                return Container(
                  width: double.infinity,
                  color: Colors.amber,
                  padding: const EdgeInsets.all(8),
                  child: const Text('You are offline. Showing cached feed when available.', textAlign: TextAlign.center),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: BlocBuilder<FeedBloc, FeedState>(
                builder: (context, state) {
                  if (state.loading && state.posts.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    controller: controller,
                    itemCount: state.posts.length + (state.loadingMore ? 1 : 0),
                    itemBuilder: (context, i) {
                      if (i >= state.posts.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final post = state.posts[i];
                      return Column(
                        children: [
                          PostCard(post: post),
                          Row(
                            children: [
                              const SizedBox(width: 12),
                              TextButton.icon(
                                onPressed: () => _showComments(post),
                                icon: const Icon(Icons.comment),
                                label: const Text('View comments'),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
