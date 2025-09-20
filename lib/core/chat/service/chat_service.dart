import 'package:authentication_ui/common/constants/app_constants.dart';
import 'package:authentication_ui/common/entities/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _generativeAi = GenerativeModel(
    model: 'gemini-1.5-flash',
    apiKey: AppConstants.geminiApiKey,
  );

  Stream<List<MessageModel>> getMessages() {
    return _firestore
        .collection('users')
        .doc(_auth.currentUser!.uid)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MessageModel.fromFirestore(doc))
            .toList());
  }

  Future<void> sendMessage(String text) async {
    final user = _auth.currentUser!;
    final message = MessageModel(
      text: text,
      timestamp: Timestamp.now(),
      isUser: true,
    );
    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('messages')
        .add(message.toFirestore());

    final response = await _generativeAi.generateContent([Content.text(text)]);

    final botMessage = MessageModel(
      text: response.text ?? '',
      timestamp: Timestamp.now(),
      isUser: false,
    );

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('messages')
        .add(botMessage.toFirestore());
  }
}
