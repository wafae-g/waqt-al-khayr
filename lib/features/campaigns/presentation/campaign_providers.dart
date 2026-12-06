import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/campaign_repository.dart';
import '../domain/campaign.dart';
import '../domain/need.dart';

final campaignRepositoryProvider = Provider<CampaignRepository>((ref) {
  return CampaignRepository();
});

final campaignsProvider = StreamProvider<List<Campaign>>((ref) {
  return ref.watch(campaignRepositoryProvider).watchCampaigns();
});

final needsProvider =
    StreamProvider.family<List<Need>, String>((ref, campaignId) {
  return ref.watch(campaignRepositoryProvider).watchNeeds(campaignId);
});