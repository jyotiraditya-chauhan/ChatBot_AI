import 'package:authentication_ui/common/entities/message_model.dart';
import 'package:authentication_ui/core/chat/service/chat_service.dart';
import 'package:flutter/material.dart';

class ChatViewModel extends ChangeNotifier {
  final ChatService _chatService = ChatService();
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Stream<List<MessageModel>> get messagesStream => _chatService.getMessages();

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    try {
      _errorMessage = null;
      notifyListeners();
      await _chatService.sendMessage(text);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      print("Error sending message: $e");
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
