import 'data_registry.dart';

class LessonLoader {
  LessonLoader._();

  static String _normalizePath(String path) {
    var normalized = path.trim().replaceAll('\\', '/');
    while (normalized.startsWith('./')) {
      normalized = normalized.substring(2);
    }
    return normalized;
  }

  static LessonRegistryEntry? findById(String id) {
    final targetId = id.trim();
    if (targetId.isEmpty) return null;

    for (final entry in NoorDataRegistry.entries) {
      if (entry.id.trim() == targetId) {
        return entry;
      }
    }
    return null;
  }

  static LessonRegistryEntry? findByFilePath(String filePath) {
    final targetPath = _normalizePath(filePath);
    if (targetPath.isEmpty) return null;

    for (final entry in NoorDataRegistry.entries) {
      if (_normalizePath(entry.filePath) == targetPath) {
        return entry;
      }
    }
    return null;
  }

  static List<dynamic>? loadById(String id) {
    final entry = findById(id);
    if (entry == null) return null;

    try {
      return entry.loadItems();
    } catch (_) {
      return null;
    }
  }

  static List<dynamic>? loadByFilePath(String filePath) {
    final entry = findByFilePath(filePath);
    if (entry == null) return null;

    try {
      return entry.loadItems();
    } catch (_) {
      return null;
    }
  }
}
