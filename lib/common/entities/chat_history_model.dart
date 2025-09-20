import 'package:cloud_firestore/cloud_firestore.dart';

class ChatHistoryModel {
  final String id;
  final String title;
  final Timestamp createdAt;
  final Timestamp lastMessageAt;
  final int messageCount;

  ChatHistoryModel({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.lastMessageAt,
    required this.messageCount,
  });

  factory ChatHistoryModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChatHistoryModel(
      id: doc.id,
      title: data['title'] ?? 'Untitled Chat',
      createdAt: data['createdAt'] ?? Timestamp.now(),
      lastMessageAt: data['lastMessageAt'] ?? Timestamp.now(),
      messageCount: data['messageCount'] ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'createdAt': createdAt,
      'lastMessageAt': lastMessageAt,
      'messageCount': messageCount,
    };
  }
}
