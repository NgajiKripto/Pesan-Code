import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'reference_model.g.dart';

@HiveType(typeId: 3)
enum ReferenceType { 
  @HiveField(0) skill, 
  @HiveField(1) design 
}

@HiveType(typeId: 4)
class Reference extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String content;
  
  @HiveField(3)
  final ReferenceType type;

  Reference({
    String? id,
    required this.name,
    required this.content,
    required this.type,
  }) : id = id ?? const Uuid().v4();

  Reference copyWith({
    String? name,
    String? content,
  }) {
    return Reference(
      id: id,
      name: name ?? this.name,
      content: content ?? this.content,
      type: type,
    );
  }
}
