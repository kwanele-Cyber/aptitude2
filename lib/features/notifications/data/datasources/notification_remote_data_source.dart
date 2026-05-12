import 'package:firebase_database/firebase_database.dart';
import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications(String userId);
  Future<void> markAsRead(String notificationId);
  Future<void> clearAll(String userId);
  Stream<NotificationModel> watchNotifications(String userId);
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final DatabaseReference _db;

  NotificationRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<NotificationModel>> getNotifications(String userId) async {
    final snapshot = await _db.child('notifications/$userId').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final notifications = <NotificationModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      notifications.add(
        NotificationModel.fromJson(Map<String, dynamic>.from(value as Map), key),
      );
    });
    notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notifications;
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    final snapshot = await _db.child('notifications').get();
    if (!snapshot.exists || snapshot.value == null) return;

    final data = Map<String, dynamic>.from(snapshot.value as Map);
    for (final uid in data.keys) {
      await _db
          .child('notifications/$uid/$notificationId/isRead')
          .set(true);
    }
  }

  @override
  Future<void> clearAll(String userId) async {
    final snapshot = await _db.child('notifications/$userId').get();
    if (!snapshot.exists || snapshot.value == null) return;

    final data = Map<String, dynamic>.from(snapshot.value as Map);
    for (final key in data.keys) {
      await _db.child('notifications/$userId/$key/isRead').set(true);
    }
  }

  @override
  Stream<NotificationModel> watchNotifications(String userId) {
    return _db.child('notifications/$userId').onChildAdded.map((event) {
      final data = Map<String, dynamic>.from(event.snapshot.value as Map);
      return NotificationModel.fromJson(data, event.snapshot.key!);
    });
  }
}
