import 'package:flutter/material.dart';

enum LessonCategory {
  qaidaAndLetters,
  tajweedAndQawaid,
  kalimahs,
  adhanAndIqamah,
  salahAndSurahs,
  dailyDuas,
  practiceGames,
}

class LessonItem {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String sectionTitleHindi;
  final String sectionTitleEnglish;
  final String pageNumber;
  final LessonCategory category;

  final String arabic;
  final String? hijjeText;
  final String? rawaniText;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  /// हर हुरूफ़ या हिस्से को अलग-अलग रंग में दिखाने के लिए रंगों की सूची
  final List<Color> letterColors;

  /// कार्ड/हाइलाइट का मुख्य रंग
  final Color cardAccentColor;

  /// कितनी बार दोहराना (जैसे रुकूअ/सज्दा में 3 बार)
  final int recommendedRepeatCount;

  /// assets/audio/... की फ़ाइल (जब असली रिकॉर्डिंग जोड़ें)
  final String? audioAsset;

  const LessonItem({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.sectionTitleHindi,
    required this.sectionTitleEnglish,
    required this.pageNumber,
    required this.category,
    required this.arabic,
    this.hijjeText,
    this.rawaniText,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
    this.letterColors = defaultPalette,
    this.cardAccentColor = const Color(0xFF1B5E20),
    this.recommendedRepeatCount = 1,
    this.audioAsset,
  });

  /// स्क्रीनशॉट की तरह अलग-अलग हुरूफ़ों के लिए जीवंत रंग पैलेट
  static const List<Color> defaultPalette = <Color>[
    Color(0xFFD81B60), // गुलाबी/मजेंटा
    Color(0xFFC62828), // लाल
    Color(0xFF1565C0), // नीला
    Color(0xFF2E7D32), // हरा
    Color(0xFFEF6C00), // नारंगी
    Color(0xFF6A1B9A), // बैंगनी
    Color(0xFF00838F), // फ़िरोज़ी
  ];
}
