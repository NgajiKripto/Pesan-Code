import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pesan_code/core/constants/ai_providers.dart';
import 'package:pesan_code/features/settings/providers/api_key_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan API Key'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: availableProviders.length,
        itemBuilder: (context, index) {
          final provider = availableProviders[index];
          return ProviderKeyCard(provider: provider);
        },
      ),
    );
  }
}

class ProviderKeyCard extends ConsumerStatefulWidget {
  final AiProviderConfig provider;

  const ProviderKeyCard({super.key, required this.provider});

  @override
  ConsumerState<ProviderKeyCard> createState() => _ProviderKeyCardState();
}

class _ProviderKeyCardState extends ConsumerState<ProviderKeyCard> {
  late final TextEditingController _controller;
  bool _isObscured = true;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final existingKey = ref.read(apiKeyProvider)[widget.provider.id];
      if (existingKey != null) {
        _controller.text = existingKey;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tidak dapat membuka URL: $url')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<Map<String, String>>(apiKeyProvider, (previous, next) {
      final currentKeyInProvider = next[widget.provider.id];
      if (currentKeyInProvider != _controller.text) {
        _controller.text = currentKeyInProvider ?? '';
      }
    });

    final hasKey = _controller.text.isNotEmpty;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  widget.provider.icon,
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.provider.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                if (hasKey)
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.provider.freeTierInfo,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'API Key',
                border: const OutlineInputBorder(),
                hintText: 'Paste your API key here',
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(_isObscured ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _isObscured = !_isObscured;
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.save),
                      onPressed: () {
                        final key = _controller.text.trim();
                        if (key.isNotEmpty) {
                          ref.read(apiKeyProvider.notifier).saveApiKey(widget.provider.id, key);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('API Key berhasil disimpan')),
                          );
                        } else {
                          ref.read(apiKeyProvider.notifier).deleteApiKey(widget.provider.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('API Key dihapus')),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              obscureText: _isObscured,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => _launchUrl(widget.provider.registrationUrl),
              child: const Text('Dapatkan API Key Gratis'),
            ),
          ],
        ),
      ),
    );
  }
}
