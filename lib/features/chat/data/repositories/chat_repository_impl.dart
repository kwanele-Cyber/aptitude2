import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_data_source.dart';
import '../models/message_model.dart';

class ChatRepositoryImpl implements IChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(String senderId, String receiverId) async {
    try {
      final messages = await remoteDataSource.getMessages(senderId, receiverId);
      return Right(messages);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch messages: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ChatConversationData>>> getConversations(String userId) async {
    try {
      final data = await remoteDataSource.getConversations(userId);
      final conversations = data.map((c) => ChatConversationData(
        id: c['id'] ?? '',
        userId: c['userId'] ?? '',
        userName: c['userName'] ?? '',
        lastMessage: c['lastMessage'] ?? '',
        timestamp: c['timestamp'] ?? '',
        unreadCount: c['unreadCount'] ?? 0,
      )).toList();
      return Right(conversations);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch conversations: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage(MessageEntity message) async {
    try {
      final model = MessageModel(
        id: message.id,
        senderId: message.senderId,
        receiverId: message.receiverId,
        content: message.content,
        timestamp: message.timestamp,
        isRead: message.isRead,
        type: message.type,
        attachmentUrl: message.attachmentUrl,
      );
      await remoteDataSource.sendMessage(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to send message: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(String messageId) async {
    try {
      await remoteDataSource.markAsRead(messageId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to mark message as read: ${e.toString()}'));
    }
  }

  @override
  Stream<List<MessageEntity>> watchMessages(String senderId, String receiverId) {
    return remoteDataSource.watchMessages(senderId, receiverId).map((msg) => [msg]);
  }
}
