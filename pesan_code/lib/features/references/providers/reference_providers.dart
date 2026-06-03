import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pesan_code/features/references/models/reference_model.dart';

class ReferenceListNotifier extends StateNotifier<List<Reference>> {
  final Box<Reference> _box;

  ReferenceListNotifier(this._box) : super(_box.values.toList().cast<Reference>());

  void addReference(Reference reference) {
    _box.put(reference.id, reference);
    state = _box.values.toList().cast<Reference>();
  }

  void updateReference(Reference reference) {
    _box.put(reference.id, reference);
    state = _box.values.toList().cast<Reference>();
  }

  void deleteReference(String id) {
    _box.delete(id);
    state = _box.values.toList().cast<Reference>();
  }
}

final referenceBoxProvider = Provider<Box<Reference>>((ref) {
  return Hive.box<Reference>('references');
});

final referenceListProvider = StateNotifierProvider<ReferenceListNotifier, List<Reference>>((ref) {
  final box = ref.watch(referenceBoxProvider);
  return ReferenceListNotifier(box);
});
