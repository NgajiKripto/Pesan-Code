import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'project_model.g.dart';

@HiveType(typeId: 0)
enum MessageRole { 
  @HiveField(0) user, 
  @HiveField(1) assistant, 
  @HiveField(2) system 
}

@HiveType(typeId: 1)
class ChatMessage extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String text;
  
  @HiveField(2)
  final MessageRole role;
  
  @HiveField(3)
  final DateTime timestamp;

  ChatMessage({
    String? id,
    required this.text,
    required this.role,
    DateTime? timestamp,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();
}

@HiveType(typeId: 2)
class Project extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String providerId;
  
  @HiveField(3)
  final String modelName;
  
  @HiveField(4)
  final DateTime lastActive;
  
  @HiveField(5)
  final List<ChatMessage> messages;
  
  @HiveField(6)
  final List<String> activeReferenceIds;

  Project({
    String? id,
    required this.name,
    required this.providerId,
    required this.modelName,
    DateTime? lastActive,
    this.messages = const [],
    this.activeReferenceIds = const [],
  })  : id = id ?? const Uuid().v4(),
        lastActive = lastActive ?? DateTime.now();

  Project copyWith({
    String? name,
    DateTime? lastActive,
    List<ChatMessage>? messages,
    List<String>? activeReferenceIds,
  }) {
    return Project(
      id: id,
      name: name ?? this.name,
      providerId: providerId,
      modelName: modelName,
      lastActive: lastActive ?? this.lastActive,
      messages: messages ?? this.messages,
      activeReferenceIds: activeReferenceIds ?? this.activeReferenceIds,
    );
  }
}
