import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';
import 'message_repository.dart';

class MessageRepositoryImpl implements MessageRepository {
  final _db = FirebaseFirestore.instance;

  @override
  Stream<List<MessageModel>> watchMessages(String requestId) {
    return _db
        .collection('requests')
        .doc(requestId)
        .collection('messages')
        .orderBy('createdAt')
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => MessageModel.fromJson(d.data(), id: d.id))
            .toList());
  }

  @override
  Future<void> sendMessage({
    required String requestId,
    required String senderId,
    required String text,
  }) async {
    final col = _db
        .collection('requests')
        .doc(requestId)
        .collection('messages');
    final doc = col.doc();
    final message = MessageModel(id: doc.id, senderId: senderId, text: text);
    await doc.set(message.toJson()..remove('id'));
  }
}