import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/post.dart';
import '../../core/utils.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../pages/profile_page.dart';
import 'video_player_widget.dart';

class PostCard extends StatelessWidget {
  final PostEntity post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: InkWell(
              onTap: () => _openProfile(context),
              child: CircleAvatar(backgroundImage: NetworkImage(post.user.avatarUrl)),
            ),
            title: InkWell(
              onTap: () => _openProfile(context),
              child: Text(post.user.username, style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            subtitle: Text(timeAgo(post.createdAt)),
          ),
          if (post.content.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(post.content),
            ),
          if (post.mediaType == MediaType.image && post.mediaUrl != null)
CachedNetworkImage(
              imageUrl: post.mediaUrl!,
              fit: BoxFit.cover,
              placeholder: (_, __) => const AspectRatio(
                aspectRatio: 1,
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (_, __, ___) => const AspectRatio(
                aspectRatio: 1,
                child: Center(child: Icon(Icons.broken_image, size: 40)),
              ),
              memCacheWidth: 1200,
              memCacheHeight: 1200,
            ),
          if (post.mediaType == MediaType.video && post.mediaUrl != null)
            CachedAutoVideo(url: post.mediaUrl!),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(post.liked ? Icons.favorite : Icons.favorite_border),
                  color: post.liked ? Colors.red : null,
                  onPressed: () {
                    context.read<FeedBloc>().add(ToggleLikeEvent(post));
                  },
                ),
                Text(post.likeCount.toString()),
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.mode_comment_outlined),
                  onPressed: () => _openComments(context),
                ),
                Text(post.commentCount.toString()),
                const Spacer(),
                IconButton(icon: const Icon(Icons.share), onPressed: () {}),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  void _openProfile(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProfilePage(user: post.user)));
  }

  Future<void> _openComments(BuildContext context) async {
   
  }
}
