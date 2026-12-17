enum TashdeedPart2Kind {
  card,
  word,
}

class TashdeedPart2CardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final TashdeedPart2Kind kind;

  const TashdeedPart2CardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.kind,
  });
}

class TashdeedPart2Row {
  final String id;
  final List<TashdeedPart2CardItem> cards;

  const TashdeedPart2Row({
    required this.id,
    required this.cards,
  });
}

class TashdeedPart2Data {
  static const String lessonTitleHindi = 'तशदीद (भाग 2)';
  static const String lessonTitleEnglish = 'Tashdeed / Shadda (Part 2)';

  static const String practiceInstructionHindi =
      'ये चन्द मिसाले हैं, बाकी ज़बानी मश्क कराये, हर एक हर्फ़ को तमाम हर्फ़ों से मिला कर इम्तेहान लेते रहें।';

  static const String practiceInstructionEnglish =
      'These are a few examples; conduct oral practice for the rest and keep testing each letter combined with all other letters.';

  // स्क्रीनशॉट (1000197408.jpg / पेज 84) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 5 पंक्तियाँ (कुल 21 कार्ड्स)
  static const List<TashdeedPart2Row> rows = <TashdeedPart2Row>[
    // Row 1 (RTL: right to left)
    TashdeedPart2Row(
      id: 'row_1',
      cards: <TashdeedPart2CardItem>[
        TashdeedPart2CardItem(
          id: 'r1_jabba',
          arabic: 'جَبَّ',
          hindiReading: 'जब्बा',
          englishReading: 'Jabba',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r1_jibba',
          arabic: 'جِبَّ',
          hindiReading: 'जिब्बा',
          englishReading: 'Jibba',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r1_jubba',
          arabic: 'جُبَّ',
          hindiReading: 'जुब्बा',
          englishReading: 'Jubba',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r1_jabbi',
          arabic: 'جَبِّ',
          hindiReading: 'जब्बि',
          englishReading: 'Jabbi',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r1_jibbi',
          arabic: 'جِبِّ',
          hindiReading: 'जिब्बि',
          englishReading: 'Jibbi',
          kind: TashdeedPart2Kind.card,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    TashdeedPart2Row(
      id: 'row_2',
      cards: <TashdeedPart2CardItem>[
        TashdeedPart2CardItem(
          id: 'r2_jubbi',
          arabic: 'جُبِّ',
          hindiReading: 'जुब्बि',
          englishReading: 'Jubbi',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r2_fa_a',
          arabic: 'فَعَّ',
          hindiReading: 'फ़अत्ता',
          englishReading: 'Fa\'a',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r2_fa_an',
          arabic: 'فَعًّا',
          hindiReading: 'फ़अत्तन्',
          englishReading: 'Fa\'an',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r2_kuwwa',
          arabic: 'كُوَّ',
          hindiReading: 'कुव्वा',
          englishReading: 'Kuwwa',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r2_tawwan',
          arabic: 'تَوًّا',
          hindiReading: 'तव्वन्',
          englishReading: 'Tawwan',
          kind: TashdeedPart2Kind.card,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    TashdeedPart2Row(
      id: 'row_3',
      cards: <TashdeedPart2CardItem>[
        TashdeedPart2CardItem(
          id: 'r3_sujji',
          arabic: 'سُجِّ',
          hindiReading: 'सुज्जि',
          englishReading: 'Sujji',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r3_addan',
          arabic: 'عَدًّا',
          hindiReading: 'अद्दन्',
          englishReading: '\'Addan',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r3_haddun',
          arabic: 'حَضٌّ',
          hindiReading: 'ह़द्ज़्ज़ुन्',
          englishReading: 'Haddun',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r3_hatta',
          arabic: 'حَتّٰى',
          hindiReading: 'ह़त्ता',
          englishReading: 'Hatta',
          kind: TashdeedPart2Kind.card,
        ),
        TashdeedPart2CardItem(
          id: 'r3_allan',
          arabic: 'عَلًّا',
          hindiReading: 'अल्लन्',
          englishReading: '\'Allan',
          kind: TashdeedPart2Kind.card,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    TashdeedPart2Row(
      id: 'row_4',
      cards: <TashdeedPart2CardItem>[
        TashdeedPart2CardItem(
          id: 'r4_iyyaka',
          arabic: 'اِيَّاكَ',
          hindiReading: 'इय्याका',
          englishReading: 'Iyyaka',
          kind: TashdeedPart2Kind.word,
        ),
        TashdeedPart2CardItem(
          id: 'r4_yadunnu',
          arabic: 'يَظُنُّ',
          hindiReading: 'यज़ुन्नु',
          englishReading: 'Yadhunnu',
          kind: TashdeedPart2Kind.word,
        ),
        TashdeedPart2CardItem(
          id: 'r4_thumma',
          arabic: 'ثُمَّ',
          hindiReading: 'सुम्मा',
          englishReading: 'Thumma',
          kind: TashdeedPart2Kind.word,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    TashdeedPart2Row(
      id: 'row_5',
      cards: <TashdeedPart2CardItem>[
        TashdeedPart2CardItem(
          id: 'r5_suyyirat',
          arabic: 'سُيِّرَتْ',
          hindiReading: 'सुय्यिरत',
          englishReading: 'Suyyirat',
          kind: TashdeedPart2Kind.word,
        ),
        TashdeedPart2CardItem(
          id: 'r5_su_irat',
          arabic: 'سُعِّرَتْ',
          hindiReading: 'सुइरत',
          englishReading: 'Su\'irat',
          kind: TashdeedPart2Kind.word,
        ),
        TashdeedPart2CardItem(
          id: 'r5_uttilat',
          arabic: 'عُطِّلَتْ',
          hindiReading: 'उत्तिलत',
          englishReading: '\'Uttilat',
          kind: TashdeedPart2Kind.word,
        ),
      ],
    ),
  ];
}
