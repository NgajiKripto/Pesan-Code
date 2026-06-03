import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pesan_code/core/network/ai_service.dart';
import 'package:pesan_code/features/projects/models/project_model.dart';
import 'package:pesan_code/features/projects/providers/project_providers.dart';

import 'package:pesan_code/features/references/providers/reference_providers.dart';

class ChatNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref ref;
  final AiService _aiService = AiService();

  ChatNotifier(this.ref) : super(const AsyncValue.data(null));

  Future<void> sendMessage(String text, {required String apiKey, required String baseUrl}) async {
    final activeProject = ref.read(activeProjectProvider);
    if (activeProject == null) return;

    final userMessage = ChatMessage(text: text, role: MessageRole.user);
    final assistantMessage = ChatMessage(text: '', role: MessageRole.assistant);

    // Update UI with user message and empty assistant message
    final updatedProject = activeProject.copyWith(
      messages: [...activeProject.messages, userMessage, assistantMessage],
      lastActive: DateTime.now(),
    );
    ref.read(projectListProvider.notifier).updateProject(updatedProject);

    state = const AsyncValue.loading();

    try {
      // Fetch references
      final allReferences = ref.read(referenceListProvider);
      final activeRefs = allReferences.where((r) => activeProject.activeReferenceIds.contains(r.id)).toList();
      
      String systemPrompt = 'Kamu adalah asisten coding yang ahli.';
      if (activeRefs.isNotEmpty) {
        systemPrompt += '\n\nIkuti aturan referensi berikut:';
        for (final ref in activeRefs) {
          systemPrompt += '\n\n--- ${ref.name} ---\n${ref.content}';
        }
      }

      // Membatasi riwayat chat (Memory Truncation) untuk menghemat token dan memori
      final rawHistory = updatedProject.messages.sublist(0, updatedProject.messages.length - 1);
      final recentHistory = rawHistory.length > 10 
          ? rawHistory.sublist(rawHistory.length - 10) 
          : rawHistory;

      final historyToSend = [
        ChatMessage(text: systemPrompt, role: MessageRole.system),
        ...recentHistory,
      ];

      final stream = _aiService.sendMessageStream(
        baseUrl: baseUrl,
        apiKey: apiKey,
        model: activeProject.modelName,
        history: historyToSend,
      );

      final fullResponseBuffer = StringBuffer();
      DateTime lastUpdate = DateTime.now();

      await for (final token in stream) {
        fullResponseBuffer.write(token);
        
        // UI Throttling: Update state maksimal setiap 50ms untuk mencegah jank/freeze
        final now = DateTime.now();
        if (now.difference(lastUpdate).inMilliseconds > 50) {
          _updateAssistantMessage(activeProject, assistantMessage.id, fullResponseBuffer.toString());
          lastUpdate = now;
        }
      }
      
      // Update final untuk memastikan token terakhir terserap
      _updateAssistantMessage(activeProject, assistantMessage.id, fullResponseBuffer.toString());
      
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void _updateAssistantMessage(Project activeProject, String messageId, String text) {
    final currentProject = ref.read(activeProjectProvider);
    if (currentProject != null) {
      final currentMessages = List<ChatMessage>.from(currentProject.messages);
      final index = currentMessages.indexWhere((m) => m.id == messageId);
      if (index != -1) {
        currentMessages[index] = ChatMessage(
          id: messageId,
          text: text,
          role: MessageRole.assistant,
        );
        
        ref.read(projectListProvider.notifier).updateProject(
          currentProject.copyWith(messages: currentMessages),
        );
      }
    }
  }
}

final chatProvider = StateNotifierProvider<ChatNotifier, AsyncValue<void>>((ref) {
  return ChatNotifier(ref);
});
