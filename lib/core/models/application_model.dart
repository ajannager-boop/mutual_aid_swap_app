class ApplicationModel {
  final String id;
  final String requestId;
  final String ownerId;
  final String applicantId;
  final String status; // pending | active | rejected | completed
  final DateTime createdAt;

  ApplicationModel({
    required this.id,
    required this.requestId,
    required this.ownerId,
    required this.applicantId,
    this.status = 'pending',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  ApplicationModel copyWith({String? status}) => ApplicationModel(
        id: id,
        requestId: requestId,
        ownerId: ownerId,
        applicantId: applicantId,
        status: status ?? this.status,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'requestId': requestId,
        'ownerId': ownerId,
        'applicantId': applicantId,
        'status': status,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ApplicationModel.fromJson(Map<String, dynamic> json, {String? id}) {
    return ApplicationModel(
      id: id ?? (json['id'] ?? '').toString(),
      requestId: (json['requestId'] ?? '').toString(),
      ownerId: (json['ownerId'] ?? '').toString(),
      applicantId: (json['applicantId'] ?? '').toString(),
      status: (json['status'] ?? 'pending').toString(),
      createdAt: DateTime.tryParse((json['createdAt'] ?? '').toString()) ?? DateTime.now(),
    );
  }
}