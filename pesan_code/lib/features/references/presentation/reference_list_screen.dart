import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pesan_code/features/references/models/reference_model.dart';
import 'package:pesan_code/features/references/providers/reference_providers.dart';

class ReferenceListScreen extends ConsumerWidget {
  const ReferenceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final references = ref.watch(referenceListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Referensi'),
      ),
      body: references.isEmpty
          ? const Center(child: Text('Belum ada referensi.'))
          : ListView.builder(
              itemCount: references.length,
              itemBuilder: (context, index) {
                final refItem = references[index];
                return ListTile(
                  leading: Icon(
                    refItem.type == ReferenceType.skill ? Icons.code : Icons.palette,
                    color: refItem.type == ReferenceType.skill ? Colors.blue : Colors.pink,
                  ),
                  title: Text(refItem.name),
                  subtitle: Text(
                    refItem.type == ReferenceType.skill ? 'Skill.md' : 'Design.md',
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: () {
                      ref.read(referenceListProvider.notifier).deleteReference(refItem.id);
                    },
                  ),
                  onTap: () {
                    _showEditor(context, refItem);
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showCreateDialog(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Referensi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.code, color: Colors.blue),
              title: const Text('Skill.md'),
              subtitle: const Text('Aturan coding, framework, dll.'),
              onTap: () {
                Navigator.pop(context);
                _showEditor(context, null, type: ReferenceType.skill);
              },
            ),
            ListTile(
              leading: const Icon(Icons.palette, color: Colors.pink),
              title: const Text('Design.md'),
              subtitle: const Text('Panduan UI, warna, spacing, dll.'),
              onTap: () {
                Navigator.pop(context);
                _showEditor(context, null, type: ReferenceType.design);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showEditor(BuildContext context, Reference? reference, {ReferenceType? type}) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => ReferenceEditorScreen(reference: reference, type: type),
      ),
    );
  }
}

class ReferenceEditorScreen extends ConsumerStatefulWidget {
  final Reference? reference;
  final ReferenceType? type;

  const ReferenceEditorScreen({super.key, this.reference, this.type});

  @override
  ConsumerState<ReferenceEditorScreen> createState() => _ReferenceEditorScreenState();
}

class _ReferenceEditorScreenState extends ConsumerState<ReferenceEditorScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.reference?.name ?? '');
    _contentController = TextEditingController(text: widget.reference?.content ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameController.text.trim();
    final content = _contentController.text.trim();

    if (name.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama dan konten tidak boleh kosong')),
      );
      return;
    }

    if (widget.reference != null) {
      final updated = widget.reference!.copyWith(name: name, content: content);
      ref.read(referenceListProvider.notifier).updateReference(updated);
    } else {
      final newRef = Reference(
        name: name,
        content: content,
        type: widget.type!,
      );
      ref.read(referenceListProvider.notifier).addReference(newRef);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.reference != null ? 'Edit Referensi' : 'Tambah Referensi'),
        actions: [
          IconButton(onPressed: _save, icon: const Icon(Icons.save_outlined)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Referensi',
                hintText: 'Misal: Flutter Best Practices',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _contentController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: 'Konten (Markdown)',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
