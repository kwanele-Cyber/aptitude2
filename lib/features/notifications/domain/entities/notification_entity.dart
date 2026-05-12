import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final String id;
  final String userId;
  final String title;
  final String body;
  final String type; // match, message, session, reminder, support
  final DateTime createdAt;
  final bool isRead;
  final String? actionUrl;
  final Map<String, dynamic>? data;

  const NotificationEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    required this.createdAt,
    required this.isRead,
    this.actionUrl,
    this.data,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        body,
        type,
        createdAt,
        isRead,
        actionUrl,
        data,
      ];
}
