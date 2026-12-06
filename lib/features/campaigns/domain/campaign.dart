import 'package:cloud_firestore/cloud_firestore.dart';

enum CampaignType { ramadan, aid, winter }

enum CampaignStatus { active, closed }

extension CampaignTypeLabel on CampaignType {
  String get label {
    switch (this) {
      case CampaignType.ramadan:
        return 'Ramadan';
      case CampaignType.aid:
        return 'Aïd';
      case CampaignType.winter:
        return 'Hiver';
    }
  }
}

class Campaign {
  final String id;
  final String title;
  final String description;
  final CampaignType type;
  final DateTime startDate;
  final DateTime endDate;
  final String organizerId;
  final CampaignStatus status;

  const Campaign({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.organizerId,
    this.status = CampaignStatus.active,
  });

  factory Campaign.fromMap(String id, Map<String, dynamic> data) {
    return Campaign(
      id: id,
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      type: CampaignType.values.firstWhere(
        (t) => t.name == data['type'],
        orElse: () => CampaignType.ramadan,
      ),
      startDate: (data['startDate'] as Timestamp).toDate(),
      endDate: (data['endDate'] as Timestamp).toDate(),
      organizerId: data['organizerId'] as String? ?? '',
      status: CampaignStatus.values.firstWhere(
        (s) => s.name == data['status'],
        orElse: () => CampaignStatus.active,
      ),
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'type': type.name,
        'startDate': Timestamp.fromDate(startDate),
        'endDate': Timestamp.fromDate(endDate),
        'organizerId': organizerId,
        'status': status.name,
        'createdAt': FieldValue.serverTimestamp(),
      };
}