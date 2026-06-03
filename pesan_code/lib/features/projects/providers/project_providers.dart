import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pesan_code/features/projects/models/project_model.dart';

class ProjectListNotifier extends StateNotifier<List<Project>> {
  final Box<Project> _box;

  ProjectListNotifier(this._box) : super(_box.values.toList().cast<Project>()) {
    // Sort by lastActive descending
    state.sort((a, b) => b.lastActive.compareTo(a.lastActive));
  }

  void addProject(Project project) {
    _box.put(project.id, project);
    _updateState();
  }

  void updateProject(Project project) {
    _box.put(project.id, project);
    _updateState();
  }

  void deleteProject(String id) {
    _box.delete(id);
    _updateState();
  }

  void _updateState() {
    final projects = _box.values.toList().cast<Project>();
    projects.sort((a, b) => b.lastActive.compareTo(a.lastActive));
    state = projects;
  }
}

final hiveBoxProvider = Provider<Box<Project>>((ref) {
  return Hive.box<Project>('projects');
});

final projectListProvider = StateNotifierProvider<ProjectListNotifier, List<Project>>((ref) {
  final box = ref.watch(hiveBoxProvider);
  return ProjectListNotifier(box);
});

final activeProjectIdProvider = StateProvider<String?>((ref) => null);

final activeProjectProvider = Provider<Project?>((ref) {
  final id = ref.watch(activeProjectIdProvider);
  final projects = ref.watch(projectListProvider);
  if (id == null) return null;
  try {
    return projects.firstWhere((p) => p.id == id);
  } catch (e) {
    return null; // Handle case where project might be deleted
  }
});
