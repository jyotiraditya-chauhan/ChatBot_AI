import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String text;
  final Timestamp timestamp;
  final bool isUser;

  MessageModel({
    required this.text,
    required this.timestamp,
    required this.isUser,
  });

  factory MessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MessageModel(
      text: data['text'] as String,
      timestamp: data['timestamp'] as Timestamp,
      isUser: data['isUser'] as bool,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'text': text,
      'timestamp': timestamp,
      'isUser': isUser,
    };
  }
}
