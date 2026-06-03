import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pesan_code/app.dart';
import 'package:pesan_code/features/projects/models/project_model.dart';
import 'package:pesan_code/features/references/models/reference_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  
  // Register adapters
  Hive.registerAdapter(MessageRoleAdapter());
  Hive.registerAdapter(ChatMessageAdapter());
  Hive.registerAdapter(ProjectAdapter());
  Hive.registerAdapter(ReferenceTypeAdapter());
  Hive.registerAdapter(ReferenceAdapter());
  
  // Open boxes
  await Hive.openBox<Project>('projects');
  await Hive.openBox<Reference>('references');

  runApp(
    const ProviderScope(
      child: PesanCodeApp(),
    ),
  );
}
