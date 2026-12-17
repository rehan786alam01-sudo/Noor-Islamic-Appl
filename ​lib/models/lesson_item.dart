class LessonItem {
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
    String? arabic,
    String? hindiReading,
    String? englishReading,
    String? translationHindi,
    String? translationEnglish,
    String? ruleNoteHindi,
    String? ruleNoteEnglish,
    String? pageNumberLabel,
    String? audioAssetPath,
    int? repeatCount,
    Map<String, dynamic>? extra,
  }) {
    return LessonItem(
      id: id ?? this.id,
      category: category ?? this.category,
      titleHindi: titleHindi ?? this.titleHindi,
      titleEnglish: titleEnglish ?? this.titleEnglish,
      arabic: arabic ?? this.arabic,
      hindiReading: hindiReading ?? this.hindiReading,
      englishReading: englishReading ?? this.englishReading,
      translationHindi: translationHindi ?? this.translationHindi,
      translationEnglish: translationEnglish ?? this.translationEnglish,
      ruleNoteHindi: ruleNoteHindi ?? this.ruleNoteHindi,
      ruleNoteEnglish: ruleNoteEnglish ?? this.ruleNoteEnglish,
      pageNumberLabel: pageNumberLabel ?? this.pageNumberLabel,
      audioAssetPath: audioAssetPath ?? this.audioAssetPath,
      repeatCount: repeatCount ?? this.repeatCount,
      extra: extra ?? this.extra,
    );
  }
}
