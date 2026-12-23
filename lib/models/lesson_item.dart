class LessonItem {
  static const Object _unset = Object();

  final String id;
  final String category;
  final String titleHindi;
  final String titleEnglish;
  final String? arabic;
  final String? hindiReading;
  final String? englishReading;
  final String? translationHindi;
  final String? translationEnglish;
  final String? ruleNoteHindi;
  final String? ruleNoteEnglish;
  final String? pageNumberLabel;
  final String? audioAssetPath;
  final int? repeatCount;
  final Map<String, dynamic>? extra;

  const LessonItem({
    required this.id,
    required this.category,
    required this.titleHindi,
    required this.titleEnglish,
    this.arabic,
    this.hindiReading,
    this.englishReading,
    this.translationHindi,
    this.translationEnglish,
    this.ruleNoteHindi,
    this.ruleNoteEnglish,
    this.pageNumberLabel,
    this.audioAssetPath,
    this.repeatCount,
    this.extra,
  });

  LessonItem copyWith({
    String? id,
    String? category,
    String? titleHindi,
    String? titleEnglish,
    Object? arabic = _unset,
    Object? hindiReading = _unset,
    Object? englishReading = _unset,
    Object? translationHindi = _unset,
    Object? translationEnglish = _unset,
    Object? ruleNoteHindi = _unset,
    Object? ruleNoteEnglish = _unset,
    Object? pageNumberLabel = _unset,
    Object? audioAssetPath = _unset,
    Object? repeatCount = _unset,
    Object? extra = _unset,
  }) {
    final Map<String, dynamic>? resolvedExtra;
    if (identical(extra, _unset)) {
      resolvedExtra =
          this.extra == null ? null : Map<String, dynamic>.from(this.extra!);
    } else {
      resolvedExtra = extra == null
          ? null
          : Map<String, dynamic>.from(extra as Map<String, dynamic>);
    }

    return LessonItem(
      id: id ?? this.id,
      category: category ?? this.category,
      titleHindi: titleHindi ?? this.titleHindi,
      titleEnglish: titleEnglish ?? this.titleEnglish,
      arabic: identical(arabic, _unset) ? this.arabic : arabic as String?,
      hindiReading: identical(hindiReading, _unset)
          ? this.hindiReading
          : hindiReading as String?,
      englishReading: identical(englishReading, _unset)
          ? this.englishReading
          : englishReading as String?,
      translationHindi: identical(translationHindi, _unset)
          ? this.translationHindi
          : translationHindi as String?,
      translationEnglish: identical(translationEnglish, _unset)
          ? this.translationEnglish
          : translationEnglish as String?,
      ruleNoteHindi: identical(ruleNoteHindi, _unset)
          ? this.ruleNoteHindi
          : ruleNoteHindi as String?,
      ruleNoteEnglish: identical(ruleNoteEnglish, _unset)
          ? this.ruleNoteEnglish
          : ruleNoteEnglish as String?,
      pageNumberLabel: identical(pageNumberLabel, _unset)
          ? this.pageNumberLabel
          : pageNumberLabel as String?,
      audioAssetPath: identical(audioAssetPath, _unset)
          ? this.audioAssetPath
          : audioAssetPath as String?,
      repeatCount: identical(repeatCount, _unset)
          ? this.repeatCount
          : repeatCount as int?,
      extra: resolvedExtra,
    );
  }
}
