import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> sendMessage({
    required String boardId,
    required String userId,
    required String userName,
    required String message,
  }) async {
    final now = DateTime.now();
    final unlockDate = now.add(const Duration(days: 365));

    final messageModel = MessageModel(
      id: '',
      userId: userId,
      userName: userName,
      message: message,
      sentAt: now,
      unlockAt: unlockDate,
      boardId: boardId,
      isUnlocked: false,
    );

    await _firestore.collection('messages').add(messageModel.toMap());
  }

  Stream<List<MessageModel>> getMessages(String boardId) {
    return _firestore
        .collection('messages')
        .where('boardId', isEqualTo: boardId)
        .snapshots()
        .map((snapshot) {
      final messages = snapshot.docs.map((doc) {
        final message = MessageModel.fromMap(doc.data(), doc.id);
        if (message.canBeUnlocked && !message.isUnlocked) {
          _unlockMessage(doc.id);
        }
        return message;
      }).toList();

      // Sort messages client-side by sentAt descending
      messages.sort((a, b) => b.sentAt.compareTo(a.sentAt));
      return messages;
    });
  }

  Future<void> _unlockMessage(String messageId) async {
    await _firestore.collection('messages').doc(messageId).update({
      'isUnlocked': true,
    });
  }
}
