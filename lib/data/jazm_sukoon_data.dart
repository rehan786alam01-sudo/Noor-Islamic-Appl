enum JazmVowelType {
  zabar,
  zer,
  pesh,
}

class JazmSukoonCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final JazmVowelType vowelType;

  const JazmSukoonCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.vowelType,
  });
}

class JazmSukoonRow {
  final String id;
  final List<JazmSukoonCardItem> cards;

  const JazmSukoonRow({
    required this.id,
    required this.cards,
  });
}

class JazmSukoonData {
  static const String lessonTitleHindi = 'जज़्म यानी सुकून';
  static const String lessonTitleEnglish = 'Jazm / Sukoon';

  static const String ruleSummaryHindi =
      'जिस हर्फ़ पर जज़्म (ْ) हो, उसे अपने से पहले वाले हर्फ़ के साथ मिलाकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'A letter carrying Jazm (ْ) is pronounced together with the preceding vowel letter.';

  // स्क्रीनशॉट (1797530361899.jpeg / पेज 77) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी पंक्तियाँ
  static const List<JazmSukoonRow> rows = <JazmSukoonRow>[
    // Row 1 (RTL: right to left)
    JazmSukoonRow(
      id: 'row_1',
      cards: <JazmSukoonCardItem>[
        JazmSukoonCardItem(
          id: 'r1_ab',
          arabic: 'اَبْ',
          hindiReading: 'अब्',
          englishReading: 'Ab',
          vowelType: JazmVowelType.zabar,
        ),
        JazmSukoonCardItem(
          id: 'r1_ib',
          arabic: 'اِبْ',
          hindiReading: 'इब्',
          englishReading: 'Ib',
          vowelType: JazmVowelType.zer,
        ),
        JazmSukoonCardItem(
          id: 'r1_ub',
          arabic: 'اُبْ',
          hindiReading: 'उब्',
          englishReading: 'Ub',
          vowelType: JazmVowelType.pesh,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    JazmSukoonRow(
      id: 'row_2',
      cards: <JazmSukoonCardItem>[
        JazmSukoonCardItem(
          id: 'r2_jab',
          arabic: 'جَبْ',
          hindiReading: 'जब',
          englishReading: 'Jab',
          vowelType: JazmVowelType.zabar,
        ),
        JazmSukoonCardItem(
          id: 'r2_jib',
          arabic: 'جِبْ',
          hindiReading: 'जिब',
          englishReading: 'Jib',
          vowelType: JazmVowelType.zer,
        ),
        JazmSukoonCardItem(
          id: 'r2_jub',
          arabic: 'جُبْ',
          hindiReading: 'जुब',
          englishReading: 'Jub',
          vowelType: JazmVowelType.pesh,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    JazmSukoonRow(
      id: 'row_3',
      cards: <JazmSukoonCardItem>[
        JazmSukoonCardItem(
          id: 'r3_baj',
          arabic: 'بَجْ',
          hindiReading: 'बज',
          englishReading: 'Baj',
          vowelType: JazmVowelType.zabar,
        ),
        JazmSukoonCardItem(
          id: 'r3_bij',
          arabic: 'بِجْ',
          hindiReading: 'बिज',
          englishReading: 'Bij',
          vowelType: JazmVowelType.zer,
        ),
        JazmSukoonCardItem(
          id: 'r3_buj',
          arabic: 'بُجْ',
          hindiReading: 'बुज',
          englishReading: 'Buj',
          vowelType: JazmVowelType.pesh,
        ),
      ],
    ),
  ];
}
