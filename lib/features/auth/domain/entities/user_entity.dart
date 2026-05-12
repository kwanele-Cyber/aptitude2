import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? profileImageUrl;
  final String trustLevel;
  final bool isAdmin;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    this.profileImageUrl,
    required this.trustLevel,
    this.isAdmin = false,
  });

  @override
  List<Object?> get props => [id, email, name, profileImageUrl, trustLevel, isAdmin];
}
