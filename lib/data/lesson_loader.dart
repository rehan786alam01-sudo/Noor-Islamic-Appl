// lib/data/lesson_loader.dart
import 'data_registry.dart';

class LessonLoader {
  LessonLoader._();

  static LessonRegistryEntry? findById(String id) {
    for (final entry in NoorDataRegistry.entries) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  static LessonRegistryEntry? findByFilePath(String filePath) {
    for (final entry in NoorDataRegistry.entries) {
      if (entry.filePath == filePath) return entry;
    }
    return null;
  }

  static List<dynamic>? loadById(String id) {
    final entry = findById(id);
    return entry?.loadItems();
  }

  static List<dynamic>? loadByFilePath(String filePath) {
    final entry = findByFilePath(filePath);
    return entry?.loadItems();
  }
}
