import '../../domain/entities/comment.dart';

class CommentModel {
  final int id;
  final String name;
  final String body;

  CommentModel({required this.id, required this.name, required this.body});

  factory CommentModel.fromJson(Map<String, dynamic> j) => CommentModel(
    id: j['id'] as int,
    name: j['name'] as String? ?? 'User',
    body: j['body'] as String? ?? '',
  );

  CommentEntity toEntity() => CommentEntity(id: id, name: name, body: body);
}
