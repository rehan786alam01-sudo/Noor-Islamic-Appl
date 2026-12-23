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
  static final Map<String, List<LessonItem>> _lessonsByKey =
      <String, List<LessonItem>>{};
  static final List<LessonCategoryInfo> _categories = <LessonCategoryInfo>[];

  static void registerCategory(
    LessonCategoryInfo category,
    List<LessonItem> items,
  ) {
    final String normalizedKey = category.key.trim();
    final int existingIndex = _categories.indexWhere(
      (LessonCategoryInfo c) => c.key.trim() == normalizedKey,
    );

    if (existingIndex >= 0) {
      _categories[existingIndex] = category;
    } else {
      _categories.add(category);
    }

    _lessonsByKey[normalizedKey] = List<LessonItem>.unmodifiable(items);
  }

  static void registerItems(String key, List<LessonItem> items) {
    final String normalizedKey = key.trim();
    _lessonsByKey[normalizedKey] = List<LessonItem>.unmodifiable(items);
  }

  static List<LessonCategoryInfo> get categories =>
      List<LessonCategoryInfo>.unmodifiable(_categories);

  static List<LessonItem> getLessons(String key) {
    return _lessonsByKey[key.trim()] ?? const <LessonItem>[];
  }

  static LessonItem? findLessonById(String key, String lessonId) {
    final String targetId = lessonId.trim();
    final List<LessonItem>? list = _lessonsByKey[key.trim()];
    if (list == null) return null;

    for (final LessonItem item in list) {
      if (item.id.trim() == targetId) return item;
    }
    return null;
  }

  static void clearAll() {
    _categories.clear();
    _lessonsByKey.clear();
  }
}
