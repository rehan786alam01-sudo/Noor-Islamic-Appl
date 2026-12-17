enum TashdeedPart1Kind {
  harakatWithShadda,
  tanweenWithShadda,
}

class TashdeedPart1CardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final TashdeedPart1Kind kind;

  const TashdeedPart1CardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.kind,
  });
}

class TashdeedPart1Row {
  final String id;
  final List<TashdeedPart1CardItem> cards;

  const TashdeedPart1Row({
    required this.id,
    required this.cards,
  });
}

class TashdeedPart1Data {
  static const String lessonTitleHindi = 'तशदीद (भाग 1)';
  static const String lessonTitleEnglish = 'Tashdeed / Shadda (Part 1)';

  static const String ruleSummaryHindi =
      'तशदीद (ّ) वाले हर्फ़ को पिछले हर्फ़ से मिलाकर और उस पर थोड़ा ज़ोर देकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'A letter with Shadda (ّ) is joined with the preceding letter and pronounced with slight emphasis.';

  // स्क्रीनशॉट (1000197406.jpg / पेज 83) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 7 पंक्तियाँ
  static const List<TashdeedPart1Row> rows = <TashdeedPart1Row>[
    // Row 1 (RTL: right to left)
    TashdeedPart1Row(
      id: 'row_1',
      cards: <TashdeedPart1CardItem>[
        TashdeedPart1CardItem(
          id: 'r1_abba',
          arabic: 'اَبَّ',
          hindiReading: 'अब्बा',
          englishReading: 'Abba',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r1_ibba',
          arabic: 'اِبَّ',
          hindiReading: 'इब्बा',
          englishReading: 'Ibba',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r1_ubba',
          arabic: 'اُبَّ',
          hindiReading: 'उब्बा',
          englishReading: 'Ubba',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r1_abbi',
          arabic: 'اَبِّ',
          hindiReading: 'अब्बि',
          englishReading: 'Abbi',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r1_ibbi',
          arabic: 'اِبِّ',
          hindiReading: 'इब्बि',
          englishReading: 'Ibbi',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    TashdeedPart1Row(
      id: 'row_2',
      cards: <TashdeedPart1CardItem>[
        TashdeedPart1CardItem(
          id: 'r2_ubbi',
          arabic: 'اُبِّ',
          hindiReading: 'उब्बि',
          englishReading: 'Ubbi',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r2_atta',
          arabic: 'اَتَّ',
          hindiReading: 'अत्ता',
          englishReading: 'Atta',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r2_itta',
          arabic: 'اِتَّ',
          hindiReading: 'इत्ता',
          englishReading: 'Itta',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r2_utta',
          arabic: 'اُتَّ',
          hindiReading: 'उत्ता',
          englishReading: 'Utta',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r2_atti',
          arabic: 'اَتِّ',
          hindiReading: 'अत्ति',
          englishReading: 'Atti',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    TashdeedPart1Row(
      id: 'row_3',
      cards: <TashdeedPart1CardItem>[
        TashdeedPart1CardItem(
          id: 'r3_itti',
          arabic: 'اِتِّ',
          hindiReading: 'इत्ति',
          englishReading: 'Itti',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r3_utti',
          arabic: 'اُتِّ',
          hindiReading: 'उत्ति',
          englishReading: 'Utti',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r3_ajja',
          arabic: 'اَجَّ',
          hindiReading: 'अज्जा',
          englishReading: 'Ajja',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r3_ijja',
          arabic: 'اِجَّ',
          hindiReading: 'इज्जा',
          englishReading: 'Ijja',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r3_ujja',
          arabic: 'اُجَّ',
          hindiReading: 'उज्जा',
          englishReading: 'Ujja',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    TashdeedPart1Row(
      id: 'row_4',
      cards: <TashdeedPart1CardItem>[
        TashdeedPart1CardItem(
          id: 'r4_ajji',
          arabic: 'اَجِّ',
          hindiReading: 'अज्जि',
          englishReading: 'Ajji',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r4_ijji',
          arabic: 'اِجِّ',
          hindiReading: 'इज्जि',
          englishReading: 'Ijji',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r4_ujji',
          arabic: 'اُجِّ',
          hindiReading: 'उज्जि',
          englishReading: 'Ujji',
          kind: TashdeedPart1Kind.harakatWithShadda,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    TashdeedPart1Row(
      id: 'row_5',
      cards: <TashdeedPart1CardItem>[
        TashdeedPart1CardItem(
          id: 'r5_abban',
          arabic: 'اَبًّا',
          hindiReading: 'अब्बन्',
          englishReading: 'Abban',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r5_ibban',
          arabic: 'اِبًّا',
          hindiReading: 'इब्बन्',
          englishReading: 'Ibban',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r5_ubban',
          arabic: 'اُبًّا',
          hindiReading: 'उब्बन्',
          englishReading: 'Ubban',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r5_abbin',
          arabic: 'اَبٍّ',
          hindiReading: 'अब्बिन्',
          englishReading: 'Abbin',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r5_ibbin',
          arabic: 'اِبٍّ',
          hindiReading: 'इब्बिन्',
          englishReading: 'Ibbin',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    TashdeedPart1Row(
      id: 'row_6',
      cards: <TashdeedPart1CardItem>[
        TashdeedPart1CardItem(
          id: 'r6_ubbin',
          arabic: 'اُبٍّ',
          hindiReading: 'उब्बिन्',
          englishReading: 'Ubbin',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r6_babbun',
          arabic: 'بَبٌّ',
          hindiReading: 'बब्बुन्',
          englishReading: 'Babbun',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r6_bibbun',
          arabic: 'بِبٌّ',
          hindiReading: 'बिब्बुन्',
          englishReading: 'Bibbun',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r6_bubbun',
          arabic: 'بُبٌّ',
          hindiReading: 'बुब्बुन्',
          englishReading: 'Bubbun',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r6_tabban',
          arabic: 'تَبًّا',
          hindiReading: 'तब्बन्',
          englishReading: 'Tabban',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
      ],
    ),

    // Row 7 (RTL: right to left)
    TashdeedPart1Row(
      id: 'row_7',
      cards: <TashdeedPart1CardItem>[
        TashdeedPart1CardItem(
          id: 'r7_tibbin',
          arabic: 'تِبٍّ',
          hindiReading: 'तिब्बिन्',
          englishReading: 'Tibbin',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
        TashdeedPart1CardItem(
          id: 'r7_tubbun',
          arabic: 'تُبٌّ',
          hindiReading: 'तुब्बुन्',
          englishReading: 'Tubbun',
          kind: TashdeedPart1Kind.tanweenWithShadda,
        ),
      ],
    ),
  ];
}
