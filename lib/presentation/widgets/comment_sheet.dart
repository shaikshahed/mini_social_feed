import 'package:flutter/material.dart';
import '../../domain/entities/comment.dart';

class CommentSheet extends StatelessWidget {
  final List<CommentEntity> comments;
  const CommentSheet({super.key, required this.comments});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(height: 4, width: 48, decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 12),
            Text("Comments", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: comments.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final c = comments[i];
                  return ListTile(
                    title: Text(c.name),
                    subtitle: Text(c.body),
                    leading: CircleAvatar(child: Text(c.name.isNotEmpty ? c.name[0] : "?")),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
