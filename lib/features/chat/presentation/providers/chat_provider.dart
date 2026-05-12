import 'package:flutter/foundation.dart';
import '../../data/models/message_model.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';

class ChatProvider with ChangeNotifier {
  final IChatRepository chatRepository;

  ChatProvider({required this.chatRepository});

  List<MessageEntity> _recentMessages = [];
  List<MessageEntity> get recentMessages => _recentMessages;

  List<ChatConversationData> _conversations = [];
  List<ChatConversationData> get conversations => _conversations;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final List<Map<String, String>> _pendingAttachments = [];
  List<Map<String, String>> get pendingAttachments => _pendingAttachments;

  Future<void> loadConversations(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await chatRepository.getConversations(userId);
    result.fold(
      (failure) => _conversations = [],
      (convs) => _conversations = convs,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadRecentMessages(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await chatRepository.getMessages('senderid', 'recieverid');
    result.fold(
      (failure) => _recentMessages = [],
      (messages) => _recentMessages = messages,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> sendMessage({
    required String senderId,
    required String receiverId,
    required String content,
  }) async {
    if (content.trim().isEmpty) return;

    final message = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: senderId,
      receiverId: receiverId,
      isRead: false,
      content: content.trim(),
      timestamp: DateTime.now(),
    );

    final result = await chatRepository.sendMessage(message);
    result.fold(
      (_) {},
      (_) {
      _recentMessages = [..._recentMessages, message];
      notifyListeners();
      },
    );
  }

  void addAttachment(String type, String name) {
    _pendingAttachments.add({'type': type, 'name': name});
    notifyListeners();
  }

  void clearAttachments() {
    _pendingAttachments.clear();
    notifyListeners();
  }
}
