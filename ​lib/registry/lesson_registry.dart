import '../models/lesson_item.dart';

class LessonCategoryInfo {
  final String key;
  final String titleHindi;
  final String titleEnglish;
  final String subtitleHindi;
  final String subtitleEnglish;

  const LessonCategoryInfo({
    required this.key,
    required this.titleHindi,
    required this.titleEnglish,
    required this.subtitleHindi,
    required this.subtitleEnglish,
  });
}

class LessonRegistry {
  static final Map<String, List<LessonItem>> _lessonsByKey = {};
  static final List<LessonCategoryInfo> _categories = [];

  static void registerCategory(
    LessonCategoryInfo category,
    List<LessonItem> items,
  ) {
    final existingIndex = _categories.indexWhere((c) => c.key == category.key);
    if (existingIndex >= 0) {
      _categories[existingIndex] = category;
    } else {
      _categories.add(category);
    }
    _lessonsByKey[category.key] = List.unmodifiable(items);
  }

  static void registerItems(String key, List<LessonItem> items) {
    _lessonsByKey[key] = List.unmodifiable(items);
  }

  static List<LessonCategoryInfo> get categories =>
      List.unmodifiable(_categories);

  static List<LessonItem> getLessons(String key) {
    return _lessonsByKey[key] ?? const [];
  }

  static LessonItem? findLessonById(String key, String lessonId) {
    final list = _lessonsByKey[key];
    if (list == null) return null;
    for (final item in list) {
      if (item.id == lessonId) return item;
    }
    return null;
  }

  static void clearAll() {
    _categories.clear();
    _lessonsByKey.clear();
  }
}
