import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/message_entity.dart';

class ChatConversationData {
  final String id;
  final String userId;
  final String userName;
  final String lastMessage;
  final String timestamp;
  final int unreadCount;

  ChatConversationData({
    required this.id,
    required this.userId,
    required this.userName,
    required this.lastMessage,
    required this.timestamp,
    required this.unreadCount,
  });
}

abstract class IChatRepository {
  Future<Either<Failure, List<MessageEntity>>> getMessages(String senderId, String receiverId);
  Future<Either<Failure, void>> sendMessage(MessageEntity message);
  Future<Either<Failure, void>> markAsRead(String messageId);
  Future<Either<Failure, List<ChatConversationData>>> getConversations(String userId);
  Stream<List<MessageEntity>> watchMessages(String senderId, String receiverId);
}
