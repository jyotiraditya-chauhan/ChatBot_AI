import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
  final String id;
  final String title;
  final Timestamp timestamp;

  Chat({required this.id, required this.title, required this.timestamp});

  factory Chat.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Chat(
      id: doc.id,
      title: data['title'] ?? 'New Chat',
      timestamp: data['timestamp'] ?? Timestamp.now(),
    );
  }
}