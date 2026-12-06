import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../domain/app_user.dart';
import 'auth_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentAppUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Waqt Al Khayr'),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authRepositoryProvider).logout(),
          ),
        ],
      ),
      body: Center(
        child: userAsync.when(
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('Erreur : $e'),
          data: (user) {
            if (user == null) return const CircularProgressIndicator();
            final roleLabel = user.role == UserRole.organizer
                ? 'Organisateur'
                : 'Donateur / Bénévole';
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Bienvenue ${user.name}',
                    style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 8),
                Text('Rôle : $roleLabel'),
              ],
            );
          },
        ),
      ),
    );
  }
}