enum ImtihanCardKind {
  syllable,
  word,
}

class ImtihanCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final ImtihanCardKind kind;

  const ImtihanCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.kind,
  });
}

class ImtihanRow {
  final String id;
  final List<ImtihanCardItem> cards;

  const ImtihanRow({
    required this.id,
    required this.cards,
  });
}

class ImtihanSukoonData {
  static const String lessonTitleHindi = 'इम्तेहान';
  static const String lessonTitleEnglish = 'Imtihan (Test / Practice)';

  static const String practiceInstructionHindi =
      'इसी तरह तमाम हर्फ़ों को बारी बारी सब हर्फ़ों से मिलाने की ज़बानी तौर पर मश्क कराई जाये।';

  static const String practiceInstructionEnglish =
      'Similarly, practice joining all letters turn by turn with every other letter orally.';

  // दाएँ से बाएँ (RTL) क्रम में पंक्तियाँ
  static const List<ImtihanRow> rows = <ImtihanRow>[
    // Row 1 (RTL: right to left)
    ImtihanRow(
      id: 'row_1',
      cards: <ImtihanCardItem>[
        ImtihanCardItem(
          id: 'r1_bas',
          arabic: 'بَسْ',
          hindiReading: 'बस',
          englishReading: 'Bas',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r1_kit',
          arabic: 'كِتْ',
          hindiReading: 'कित',
          englishReading: 'Kit',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r1_jia',
          arabic: 'جِعْ',
          hindiReading: 'जिअ',
          englishReading: 'Ji\'a',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r1_jul',
          arabic: 'جُلْ',
          hindiReading: 'जुल',
          englishReading: 'Jul',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r1_ghul',
          arabic: 'غُلْ',
          hindiReading: 'ग़ुल',
          englishReading: 'Ghul',
          kind: ImtihanCardKind.syllable,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    ImtihanRow(
      id: 'row_2',
      cards: <ImtihanCardItem>[
        ImtihanCardItem(
          id: 'r2_wah',
          arabic: 'وَحْ',
          hindiReading: 'वह़',
          englishReading: 'Wah',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r2_ma_u',
          arabic: 'مَاءُ',
          hindiReading: 'माउ',
          englishReading: 'Ma\'u',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r2_ihu',
          arabic: 'اِهُ',
          hindiReading: 'इहु',
          englishReading: 'Ihu',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r2_nas',
          arabic: 'نَصْ',
          hindiReading: 'नस',
          englishReading: 'Nas',
          kind: ImtihanCardKind.syllable,
        ),
        ImtihanCardItem(
          id: 'r2_ra_u',
          arabic: 'رَءُ',
          hindiReading: 'रउ',
          englishReading: 'Ra\'u',
          kind: ImtihanCardKind.syllable,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    ImtihanRow(
      id: 'row_3',
      cards: <ImtihanCardItem>[
        ImtihanCardItem(
          id: 'r3_yajalu',
          arabic: 'يَجْعَلُ',
          hindiReading: 'यजअलु',
          englishReading: 'Yaj\'alu',
          kind: ImtihanCardKind.word,
        ),
        ImtihanCardItem(
          id: 'r3_laqad',
          arabic: 'لَقَدْ',
          hindiReading: 'लक़द',
          englishReading: 'Laqad',
          kind: ImtihanCardKind.word,
        ),
        ImtihanCardItem(
          id: 'r3_khalaqna',
          arabic: 'خَلَقْنَا',
          hindiReading: 'ख़लक़ना',
          englishReading: 'Khalaqna',
          kind: ImtihanCardKind.word,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    ImtihanRow(
      id: 'row_4',
      cards: <ImtihanCardItem>[
        ImtihanCardItem(
          id: 'r4_atamna',
          arabic: 'اَطْعَمْنَا',
          hindiReading: 'अतअमना',
          englishReading: 'At\'amna',
          kind: ImtihanCardKind.word,
        ),
        ImtihanCardItem(
          id: 'r4_naqan',
          arabic: 'نَقْعًا',
          hindiReading: 'नक़अन',
          englishReading: 'Naq\'an',
          kind: ImtihanCardKind.word,
        ),
        ImtihanCardItem(
          id: 'r4_burujun',
          arabic: 'بُرُوجٌ',
          hindiReading: 'बुरूजुन्',
          englishReading: 'Burujun',
          kind: ImtihanCardKind.word,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    ImtihanRow(
      id: 'row_5',
      cards: <ImtihanCardItem>[
        ImtihanCardItem(
          id: 'r5_muhitun',
          arabic: 'مُحِيطٌ',
          hindiReading: 'मुहीतुन्',
          englishReading: 'Muhitun',
          kind: ImtihanCardKind.word,
        ),
        ImtihanCardItem(
          id: 'r5_ihdina',
          arabic: 'اِهْدِنَا',
          hindiReading: 'इहदिना',
          englishReading: 'Ihdina',
          kind: ImtihanCardKind.word,
        ),
      ],
    ),
  ];
}
