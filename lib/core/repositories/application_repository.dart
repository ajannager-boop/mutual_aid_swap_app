import '../models/application_model.dart';

abstract class ApplicationRepository {
  Stream<List<ApplicationModel>> watchApplications();
  Future<void> apply({
    required String requestId,
    required String ownerId,
    required String applicantId,
  });
  Future<void> setStatus(String applicationId, String status);
}