class RequestModel {
  final String id;
  final String ownerId;
  final String ownerName;
  final String title;
  final String description;
  final String offerCategory;
  final String status; // open | accepted | completed | expired
  final String locationLabel;
  final String rewardNote;
  final DateTime createdAt;
  final DateTime expiresAt;

  RequestModel({
    required this.id,
    required this.ownerId,
    this.ownerName = 'Demo Kullanıcı',
    required this.title,
    required this.description,
    required this.offerCategory,
    this.status = 'open',
    this.locationLabel = '',
    this.rewardNote = '',
    DateTime? createdAt,
    required this.expiresAt,
  }) : createdAt = createdAt ?? DateTime.now();

  bool get isOpen => status == 'open';
  bool get isExpired => expiresAt.isBefore(DateTime.now());
  int get daysLeft => expiresAt.difference(DateTime.now()).inDays;

  RequestModel copyWith({
    String? id,
    String? ownerId,
    String? ownerName,
    String? title,
    String? description,
    String? offerCategory,
    String? status,
    String? locationLabel,
    String? rewardNote,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) {
    return RequestModel(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      title: title ?? this.title,
      description: description ?? this.description,
      offerCategory: offerCategory ?? this.offerCategory,
      status: status ?? this.status,
      locationLabel: locationLabel ?? this.locationLabel,
      rewardNote: rewardNote ?? this.rewardNote,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'ownerId': ownerId,
        'ownerName': ownerName,
        'title': title,
        'description': description,
        'offerCategory': offerCategory,
        'status': status,
        'locationLabel': locationLabel,
        'rewardNote': rewardNote,
        'createdAt': createdAt.toIso8601String(),
        'expiresAt': expiresAt.toIso8601String(),
      };

  factory RequestModel.fromJson(Map<String, dynamic> json, {String? id}) {
    return RequestModel(
      id: id ?? (json['id'] ?? '').toString(),
      ownerId: (json['ownerId'] ?? '').toString(),
      ownerName: (json['ownerName'] ?? 'Demo Kullanıcı').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      offerCategory: (json['offerCategory'] ?? 'Diğer').toString(),
      status: (json['status'] ?? 'open').toString(),
      locationLabel: (json['locationLabel'] ?? '').toString(),
      rewardNote: (json['rewardNote'] ?? '').toString(),
      createdAt: _parseDate(json['createdAt']),
      expiresAt: _parseDate(json['expiresAt']),
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString()) ?? DateTime.now();
  }
}