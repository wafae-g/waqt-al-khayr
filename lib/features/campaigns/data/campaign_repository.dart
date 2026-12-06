import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/campaign.dart';
import '../domain/need.dart';

class CampaignRepository {
  CampaignRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _campaigns =>
      _db.collection('campaigns');

  Stream<List<Campaign>> watchCampaigns() {
    return _campaigns
        .orderBy('startDate', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => Campaign.fromMap(d.id, d.data()))
            .toList());
  }

  Stream<List<Need>> watchNeeds(String campaignId) {
    return _campaigns
        .doc(campaignId)
        .collection('needs')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => Need.fromMap(d.id, d.data())).toList());
  }

  Future<void> createCampaign(Campaign campaign, List<Need> needs) async {
    final doc = _campaigns.doc();
    final batch = _db.batch();
    batch.set(doc, campaign.toMap());
    for (final need in needs) {
      batch.set(doc.collection('needs').doc(), need.toMap());
    }
    await batch.commit();
  }

  Future<void> closeCampaign(String campaignId) {
    return _campaigns.doc(campaignId).update({'status': 'closed'});
  }
}