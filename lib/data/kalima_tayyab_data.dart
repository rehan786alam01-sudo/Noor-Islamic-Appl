class KalimaItem {
  final int number;
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const KalimaItem({
    required this.number,
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class KalimateIslamData {
  static const String sectionTitleHindi = '27 कलिमाते इस्लाम';
  static const String sectionTitleEnglish = '27 Kalimahs of Islam';
  static const String pageNumberLabel = '125';

  static const String instructionHindi =
      'हिदायत: बच्चों को अच्छी तरह जुबानी तर्जुमा के साथ याद करा दिये जाए ।';

  static const String instructionEnglish =
      'Instruction: Children should be taught to memorize these well orally along with their translation.';

  // स्क्रीनशॉट (1797533415121.jpeg / पेज 125) के अनुसार कलमा तय्यब
  static const List<KalimaItem> kalimas = <KalimaItem>[
    KalimaItem(
      number: 1,
      id: 'kalima_tayyab',
      titleHindi: 'कलमा तय्यब',
      titleEnglish: 'Kalima Tayyab (Word of Purity)',
      arabic: 'لَا اِلٰهَ اِلَّا اللّٰهُ مُحَمَّدٌ رَّسُولُ اللّٰهِ ॰',
      hindiReading: 'ला इलाहा इलल्लाहु मुहम्मदुर्रसूलुल्लाहि !',
      englishReading: 'La ilaha illallahu Muhammadur-Rasulullahi!',
      translationHindi:
          'अल्लाह के सिवा कोई इबादत के लायक नहीं, हज़रत मुहम्मद सलल्लाहो अलैहि वसल्लम अल्लाह के रसूल हैं ।',
      translationEnglish:
          'There is no deity worthy of worship except Allah, and Prophet Muhammad (peace and blessings be upon him) is the Messenger of Allah.',
    ),
  ];
}
