class Takhti18DoubleTashdeedItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final List<String> shaddaLettersArabic;
  final String noteHindi;
  final String noteEnglish;

  const Takhti18DoubleTashdeedItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.shaddaLettersArabic,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class Takhti18DoubleTashdeedRow {
  final String id;
  final List<Takhti18DoubleTashdeedItem> items;

  const Takhti18DoubleTashdeedRow({
    required this.id,
    required this.items,
  });
}

class Takhti18TashdeedMaahTashdeedData {
  static const String takhtiTitleHindi = '18 तख़्ती नम्बर';
  static const String takhtiTitleEnglish = 'Takhti Number 18';

  static const String subTitleHindi = 'तशदीद माह तशदीद';
  static const String subTitleEnglish = 'Tashdeed with Tashdeed (Double Shadda)';

  static const String pageNumberLabel = '95';

  static const String ruleSummaryHindi =
      'जब किसी शब्द में दो जगह तशदीद (ّ) आए तो दोनों तशदीद वाले हर्फ़ों को ज़ोर और स्पष्टता के साथ मिलाकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When a word contains two Shadda (ّ) marks, both emphasized letters must be pronounced clearly with proper joining.';

  // स्क्रीनशॉट (1797531633809.jpeg / पेज 95) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 2 पंक्तियाँ (कुल 6 शब्द)
  static const List<Takhti18DoubleTashdeedRow> rows =
      <Takhti18DoubleTashdeedRow>[
    // Row 1 (RTL: right to left)
    Takhti18DoubleTashdeedRow(
      id: 'row_1',
      items: <Takhti18DoubleTashdeedItem>[
        Takhti18DoubleTashdeedItem(
          id: 'r1_illiyyuna',
          arabic: 'عِلِّيُونَ',
          hindiReading: 'इल्लिय्यूना',
          englishReading: '\'Illiyyuna',
          shaddaLettersArabic: <String>['ل', 'ي'],
          noteHindi: 'लाम (لِّ) और या (يُّ) दोनों पर तशदीद है।',
          noteEnglish: 'Shadda appears on both Lam (لِّ) and Ya (يُّ).',
        ),
        Takhti18DoubleTashdeedItem(
          id: 'r1_yazzakka',
          arabic: 'يَزَّكّٰى',
          hindiReading: 'यज़्ज़क्का',
          englishReading: 'Yazzakka',
          shaddaLettersArabic: <String>['ز', 'ك'],
          noteHindi: 'ज़ाल/ज़ा (زَّ) और काफ़ (كّٰى) दोनों पर तशदीद है।',
          noteEnglish: 'Shadda appears on both Za (زَّ) and Kaf (كّٰى).',
        ),
        Takhti18DoubleTashdeedItem(
          id: 'r1_yazzakkaru',
          arabic: 'يَذَّكَّرُ',
          hindiReading: 'यज़्ज़क्करु',
          englishReading: 'Yadh-dhakkaru',
          shaddaLettersArabic: <String>['ذ', 'ك'],
          noteHindi: 'ज़ाल (ذَّ) और काफ़ (كَّ) दोनों पर तशदीद है।',
          noteEnglish: 'Shadda appears on both Dhal (ذَّ) and Kaf (كَّ).',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    Takhti18DoubleTashdeedRow(
      id: 'row_2',
      items: <Takhti18DoubleTashdeedItem>[
        Takhti18DoubleTashdeedItem(
          id: 'r2_muzzammilu',
          arabic: 'مُزَّمِّلُ',
          hindiReading: 'मुज़्ज़म्मिलु',
          englishReading: 'Muzzammilu',
          shaddaLettersArabic: <String>['ز', 'م'],
          noteHindi: 'ज़ा (زَّ) और मीम (مِّ) दोनों पर तशदीद है।',
          noteEnglish: 'Shadda appears on both Za (زَّ) and Mim (مِّ).',
        ),
        Takhti18DoubleTashdeedItem(
          id: 'r2_muddaththiru',
          arabic: 'مُدَّثِّرُ',
          hindiReading: 'मुद्दस्सिरु',
          englishReading: 'Muddaththiru',
          shaddaLettersArabic: <String>['د', 'ث'],
          noteHindi: 'दाल (دَّ) और सा (ثِّ) दोनों पर तशदीद है।',
          noteEnglish: 'Shadda appears on both Dal (دَّ) and Tha (ثِّ).',
        ),
        Takhti18DoubleTashdeedItem(
          id: 'r2_illiyyina',
          arabic: 'عِلِّيِّينَ',
          hindiReading: 'इल्लिय्यीना',
          englishReading: '\'Illiyyina',
          shaddaLettersArabic: <String>['ل', 'ي'],
          noteHindi: 'लाम (لِّ) और या (يِّ) दोनों पर तशदीद है।',
          noteEnglish: 'Shadda appears on both Lam (لِّ) and Ya (يِّ).',
        ),
      ],
    ),
  ];
}
