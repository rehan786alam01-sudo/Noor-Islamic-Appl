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

  static List<dynamic>? _loadFromEntry(LessonRegistryEntry? entry) {
    if (entry == null) return null;

    final loader = entry.loadItems;
    if (loader == null) return const <dynamic>[];

    try {
      return loader();
    } catch (_) {
      return null;
    }
  }

  static List<dynamic>? loadById(String id) {
    return _loadFromEntry(findById(id));
  }

  static List<dynamic>? loadByFilePath(String filePath) {
    return _loadFromEntry(findByFilePath(filePath));
  }
}
