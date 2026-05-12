import 'package:flutter/foundation.dart';
import '../../../notifications/domain/repositories/notification_repository.dart';
import '../../../notifications/domain/entities/notification_entity.dart';

class NotificationProvider with ChangeNotifier {
  final INotificationRepository notificationRepository;

  NotificationProvider({required this.notificationRepository});

  List<NotificationEntity> _notifications = [];
  List<NotificationEntity> get notifications => _notifications;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadNotifications(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await notificationRepository.getNotifications(userId);
    result.fold(
      (failure) => _notifications = [],
      (notifs) => _notifications = notifs,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> markAsRead(String notificationId) async {
    final result = await notificationRepository.markAsRead(notificationId);
    result.fold(
      (failure) => null,
      (_) {
        final index = _notifications.indexWhere((n) => n.id == notificationId);
        if (index != -1) {
          _notifications[index] = NotificationEntity(
            id: _notifications[index].id,
            userId: _notifications[index].userId,
            title: _notifications[index].title,
            body: _notifications[index].body,
            type: _notifications[index].type,
            createdAt: _notifications[index].createdAt,
            isRead: true,
            actionUrl: _notifications[index].actionUrl,
            data: _notifications[index].data,
          );
          notifyListeners();
        }
      },
    );
  }

  Future<void> markAllAsRead() async {
    // In a real app, call a repository method. For mock, just update local list.
    for (int i = 0; i < _notifications.length; i++) {
      if (!_notifications[i].isRead) {
        _notifications[i] = NotificationEntity(
          id: _notifications[i].id,
          userId: _notifications[i].userId,
          title: _notifications[i].title,
          body: _notifications[i].body,
          type: _notifications[i].type,
          createdAt: _notifications[i].createdAt,
          isRead: true,
          actionUrl: _notifications[i].actionUrl,
          data: _notifications[i].data,
        );
      }
    }
    notifyListeners();
  }
}
