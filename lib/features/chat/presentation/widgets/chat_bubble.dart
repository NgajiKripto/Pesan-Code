import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isUser;
  final VoidCallback showLightEditor;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isUser,
    required this.showLightEditor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 4),
            constraints: BoxConstraints(maxWidth: screenWidth * 0.85),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: isUser ? colorScheme.primary : colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(24),
                topRight: const Radius.circular(24),
                bottomLeft: Radius.circular(isUser ? 24 : 4),
                bottomRight: Radius.circular(isUser ? 4 : 24),
              ),
            ),
            child: isUser
                ? Text(
                    message,
                    style: TextStyle(color: colorScheme.onPrimary, height: 1.4),
                  )
                : MarkdownBody(
                    data: message,
                    selectable: true,
                    styleSheet: MarkdownStyleSheet(
                      p: TextStyle(color: colorScheme.onSurface, height: 1.5, fontSize: 15),
                      code: TextStyle(
                        backgroundColor: colorScheme.surfaceContainerHighest.withOpacity(0.5),
                        fontFamily: 'monospace',
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      codeblockDecoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.3)),
                      ),
                    ),
                  ),
          ),
          if (!isUser && message.contains('```'))
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 12),
              child: TextButton.icon(
                onPressed: showLightEditor,
                icon: const Icon(Icons.edit_note, size: 18),
                label: const Text('Edit / Lihat Kode', style: TextStyle(fontSize: 13)),
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
