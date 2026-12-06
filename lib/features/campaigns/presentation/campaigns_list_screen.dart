import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../../auth/domain/app_user.dart';
import '../../auth/presentation/auth_providers.dart';
import '../domain/campaign.dart';
import 'campaign_providers.dart';

String _fmt(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

class CampaignsListScreen extends ConsumerWidget {
  const CampaignsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final campaigns = ref.watch(campaignsProvider);
    final user = ref.watch(currentAppUserProvider).value;
    final roleLabel = user?.role == UserRole.organizer
        ? 'Organisateur'
        : 'Donateur / Bénévole';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campagnes'),
        actions: [
          if (user != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text('${user.name} · $roleLabel'),
              ),
            ),
          IconButton(
            tooltip: 'Se déconnecter',
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authRepositoryProvider).logout(),
          ),
        ],
      ),
      body: campaigns.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur : $e')),
        data: (list) {
          if (list.isEmpty) {
            return const Center(child: Text('Aucune campagne pour le moment.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, i) => _CampaignCard(campaign: list[i]),
          );
        },
      ),
    );
  }
}

class _CampaignCard extends StatelessWidget {
  const _CampaignCard({required this.campaign});

  final Campaign campaign;

  @override
  Widget build(BuildContext context) {
    final closed = campaign.status == CampaignStatus.closed;
    return Card(
      child: ListTile(
        title: Text(campaign.title),
        subtitle: Text(
          '${campaign.type.label} · ${_fmt(campaign.startDate)} → ${_fmt(campaign.endDate)}',
        ),
        trailing: Chip(label: Text(closed ? 'Terminée' : 'En cours')),
      ),
    );
  }
}