import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pesan_code/core/constants/ai_providers.dart';
import 'package:pesan_code/features/chat/presentation/chat_screen.dart';
import 'package:pesan_code/features/projects/models/project_model.dart';
import 'package:pesan_code/features/projects/presentation/widgets/project_card.dart';
import 'package:pesan_code/features/projects/providers/project_providers.dart';
import 'package:pesan_code/features/references/presentation/reference_list_screen.dart';
import 'package:pesan_code/features/settings/presentation/settings_screen.dart';

class ProjectListScreen extends ConsumerWidget {
  const ProjectListScreen({super.key});

  void _showLimitDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limit Tercapai'),
        content: const Text(
          'Versi gratis maksimal 3 project. Hapus project lama atau upgrade ke Pro untuk unlimited.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Nanti'),
          ),
          FilledButton(
            onPressed: () {},
            child: const Text('Upgrade Pro'),
          ),
        ],
      ),
    );
  }

  void _showProviderSelection(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Pilih AI Provider',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ...availableProviders.map((provider) => ListTile(
                  leading: Text(
                    provider.icon,
                    style: const TextStyle(fontSize: 24),
                  ),
                  title: Text(
                    provider.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    provider.defaultModel,
                    style: const TextStyle(fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    final newProject = Project(
                      name: 'Project ${DateTime.now().millisecond}',
                      providerId: provider.id,
                      modelName: provider.defaultModel,
                    );
                    ref.read(projectListProvider.notifier).addProject(newProject);
                    ref.read(activeProjectIdProvider.notifier).state = newProject.id;
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ChatScreen()),
                    );
                  },
                )),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(projectListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text(
              'Pesan Code',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ReferenceListScreen()),
                ),
                icon: const Icon(Icons.library_books_outlined),
                tooltip: 'Kelola Referensi',
              ),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsScreen()),
                ),
                icon: const Icon(Icons.settings_outlined),
                tooltip: 'Pengaturan',
              ),
              const SizedBox(width: 8),
            ],
          ),
          if (projects.isEmpty)
            const SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'Belum ada project.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final project = projects[index];
                    return ProjectCard(
                      project: project,
                      onTap: () {
                        ref.read(activeProjectIdProvider.notifier).state = project.id;
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ChatScreen()),
                        );
                      },
                      onDelete: () {
                        ref.read(projectListProvider.notifier).deleteProject(project.id);
                      },
                    );
                  },
                  itemCount: projects.length,
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => projects.length >= 3
            ? _showLimitDialog(context)
            : _showProviderSelection(context, ref),
        label: const Text('Mulai Coding'),
        icon: const Icon(Icons.add),
        elevation: 2,
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(color: theme.colorScheme.outlineVariant.withOpacity(0.3)),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${projects.length}/3 project',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            const Spacer(),
            if (projects.length >= 3)
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Upgrade Pro',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
