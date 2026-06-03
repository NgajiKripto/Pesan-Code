import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pesan_code/core/constants/ai_providers.dart';
import 'package:pesan_code/features/chat/presentation/light_editor.dart';
import 'package:pesan_code/features/chat/presentation/widgets/chat_attachment_widgets.dart';
import 'package:pesan_code/features/chat/presentation/widgets/chat_bubble.dart';
import 'package:pesan_code/features/chat/presentation/widgets/chat_input_area.dart';
import 'package:pesan_code/features/chat/presentation/widgets/quick_actions_bar.dart';
import 'package:pesan_code/features/chat/providers/chat_providers.dart';
import 'package:pesan_code/features/projects/models/project_model.dart';
import 'package:pesan_code/features/projects/providers/project_providers.dart';
import 'package:pesan_code/features/references/models/reference_model.dart';
import 'package:pesan_code/features/references/providers/reference_providers.dart';
import 'package:pesan_code/features/settings/providers/api_key_provider.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  File? _selectedFile;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'txt', 'dart', 'js', 'ts', 'html', 'css', 'json', 'yaml', 'yml', 
        'md', 'py', 'c', 'cpp', 'java', 'xml', 'sh'
      ],
    );

    if (result != null) {
      final file = File(result.files.single.path!);
      final fileSize = await file.length();
      
      if (fileSize > 500 * 1024) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.fileTooLarge)),
          );
        }
        return;
      }

      setState(() {
        _selectedFile = file;
      });
    }
  }

  void _showReferencePanel(Project project, List<Reference> references) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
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
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      l10n.activeReferences,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  if (references.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text(l10n.noReferences),
                    ),
                  ...references.map((refItem) {
                    final isSelected = project.activeReferenceIds.contains(refItem.id);
                    return CheckboxListTile(
                      secondary: Icon(
                        refItem.type == ReferenceType.skill ? Icons.code : Icons.palette,
                        color: refItem.type == ReferenceType.skill ? Colors.blue : Colors.pink,
                      ),
                      title: Text(refItem.name),
                      subtitle: Text(
                        refItem.type == ReferenceType.skill ? 'Skill.md' : 'Design.md',
                      ),
                      value: isSelected,
                      onChanged: (value) {
                        final newIds = List<String>.from(project.activeReferenceIds);
                        if (value == true) {
                          newIds.add(refItem.id);
                        } else {
                          newIds.remove(refItem.id);
                        }
                        final updatedProject = project.copyWith(activeReferenceIds: newIds);
                        ref.read(projectListProvider.notifier).updateProject(updatedProject);
                        
                        setModalState(() {});
                        setState(() {});
                      },
                    );
                  }),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _handleSendMessage(
    String? apiKey,
    AiProviderConfig providerConfig,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    if (_controller.text.isEmpty && _selectedFile == null) return;

    if (apiKey == null || apiKey.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.apiKeyMissing(providerConfig.name)),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    
    String messageText = _controller.text;
    if (_selectedFile != null) {
      try {
        final fileContent = await _selectedFile!.readAsString();
        messageText = '```\n// ${_selectedFile!.path.split('/').last}\n$fileContent\n```\n\n$messageText';
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.onlyTextFilesSupported)),
          );
        }
        return;
      }
    }

    await ref.read(chatProvider.notifier).sendMessage(
      messageText,
      apiKey: apiKey,
      baseUrl: providerConfig.baseUrl,
    );
    
    _controller.clear();
    setState(() {
      _selectedFile = null;
    });
  }

  void _showLightEditor(String code) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, __) => LightEditor(initialCode: code),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final project = ref.watch(activeProjectProvider);
    final chatState = ref.watch(chatProvider);
    final apiKeys = ref.watch(apiKeyProvider);
    final allReferences = ref.watch(referenceListProvider);
    final l10n = AppLocalizations.of(context)!;

    if (project == null) {
      return Scaffold(
        body: Center(child: Text(l10n.selectProjectFirst)),
      );
    }

    final activeRefs = allReferences
        .where((r) => project.activeReferenceIds.contains(r.id))
        .toList();
    final providerConfig = availableProviders.firstWhere(
      (p) => p.id == project.providerId,
      orElse: () => availableProviders.first,
    );
    final apiKey = apiKeys[project.providerId];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18, 
              backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: Text(
                providerConfig.icon,
                style: const TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  project.name,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  '${providerConfig.name} • ${project.modelName}',
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: project.messages.length,
              itemBuilder: (context, index) {
                final msg = project.messages[index];
                if (msg.role == MessageRole.system) return const SizedBox.shrink();
                return ChatBubble(
                  message: msg.text, 
                  isUser: msg.role == MessageRole.user,
                  showLightEditor: () => _showLightEditor(msg.text),
                );
              },
            ),
          ),
          if (chatState.hasError)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  chatState.error.toString(),
                  style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer),
                ),
              ),
            ),
          if (chatState.isLoading)
            LinearProgressIndicator(
              backgroundColor: Colors.transparent,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
              minHeight: 2,
            ),
          ReferenceIndicator(
            activeRefs: activeRefs,
            onTap: () => _showReferencePanel(project, allReferences),
          ),
          QuickActionsBar(
            onActionSelected: (prompt) {
              _controller.text = prompt;
            },
          ),
          if (_selectedFile != null)
            FileAttachmentPreview(
              fileName: _selectedFile!.path.split('/').last,
              onRemove: () => setState(() => _selectedFile = null),
            ),
          ChatInputArea(
            controller: _controller,
            onAttachmentPressed: _pickFile,
            onSend: () => _handleSendMessage(apiKey, providerConfig),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
