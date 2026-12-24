import '../models/message_model.dart';

abstract class MessageRepository {
  Stream<List<MessageModel>> watchMessages(String requestId);
  Future<void> sendMessage({
    required String requestId,
    required String senderId,
    required String text,
  });
}