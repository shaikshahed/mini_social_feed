import '../../domain/entities/user.dart';

class UserModel {
  final int id;
  final String name;
  final String username;

  UserModel({required this.id, required this.name, required this.username});

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
    id: j['id'] as int,
    name: j['name'] as String? ?? '',
    username: j['username'] as String? ?? '',
  );

  UserEntity toEntity() => UserEntity(
    id: id,
    name: name,
    username: username,
    avatarUrl: "https://i.pravatar.cc/150?img=$id",
  );
}
