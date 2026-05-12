import 'package:firebase_database/firebase_database.dart';
import '../models/message_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<MessageModel>> getMessages(String senderId, String receiverId);
  Future<void> sendMessage(MessageModel message);
  Future<void> markAsRead(String messageId);
  Future<List<Map<String, dynamic>>> getConversations(String userId);
  Stream<MessageModel> watchMessages(String senderId, String receiverId);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final DatabaseReference _db;

  ChatRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  String _conversationId(String uid1, String uid2) {
    final ids = [uid1, uid2]..sort();
    return '${ids[0]}_${ids[1]}';
  }

  @override
  Future<List<MessageModel>> getMessages(String senderId, String receiverId) async {
    final convId = _conversationId(senderId, receiverId);
    final snapshot = await _db.child('chat/$convId/messages').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final messages = <MessageModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      messages.add(MessageModel.fromJson(Map<String, dynamic>.from(value as Map), key));
    });
    messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return messages;
  }

  @override
  Future<void> sendMessage(MessageModel message) async {
    final convId = _conversationId(message.senderId, message.receiverId);
    final ref = _db.child('chat/$convId/messages').push();
    await ref.set(message.toJson());

    await _db.child('chat/$convId/metadata/lastMessage').set(message.content);
    await _db.child('chat/$convId/metadata/timestamp').set(
      message.timestamp.toIso8601String(),
    );
  }

  @override
  Future<void> markAsRead(String messageId) async {
    final snapshot = await _db.child('chat').get();
    if (!snapshot.exists || snapshot.value == null) return;

    final data = Map<String, dynamic>.from(snapshot.value as Map);
    for (final convId in data.keys) {
      await _db.child('chat/$convId/messages/$messageId/isRead').set(true);
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getConversations(String userId) async {
    final snapshot = await _db.child('chat').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final conversations = <Map<String, dynamic>>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);

    for (final convId in data.keys) {
      if (convId == 'metadata') continue;
      if (convId.startsWith(userId) || convId.endsWith('_$userId')) {
        final meta = data[convId]['metadata'] as Map?;
        if (meta == null) continue;

        final parts = convId.split('_');
        final otherId = parts[0] == userId ? parts[1] : parts[0];

        conversations.add({
          'id': convId,
          'userId': otherId,
          'userName': otherId,
          'lastMessage': meta['lastMessage'] ?? '',
          'timestamp': meta['timestamp'] ?? '',
          'unreadCount': 0,
        });
      }
    }

    return conversations;
  }

  @override
  Stream<MessageModel> watchMessages(String senderId, String receiverId) {
    final convId = _conversationId(senderId, receiverId);
    return _db.child('chat/$convId/messages').onChildAdded.map((event) {
      final data = Map<String, dynamic>.from(event.snapshot.value as Map);
      return MessageModel.fromJson(data, event.snapshot.key!);
    });
  }
}
