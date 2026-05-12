import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_data_source.dart';

class NotificationRepositoryImpl implements INotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications(String userId) async {
    try {
      final notifications = await remoteDataSource.getNotifications(userId);
      return Right(notifications);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch notifications: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(String notificationId) async {
    try {
      await remoteDataSource.markAsRead(notificationId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to mark notification as read: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> clearAll(String userId) async {
    try {
      await remoteDataSource.clearAll(userId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to clear notifications: ${e.toString()}'));
    }
  }

  @override
  Stream<List<NotificationEntity>> watchNotifications(String userId) {
    return remoteDataSource.watchNotifications(userId).map((n) => [n]);
  }
}
