enum JazmPart2CardKind {
  word,
  phrase,
}

class JazmSukoonPart2Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final JazmPart2CardKind kind;

  const JazmSukoonPart2Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.kind,
  });
}

class JazmSukoonPart2Row {
  final String id;
  final List<JazmSukoonPart2Item> cards;

  const JazmSukoonPart2Row({
    required this.id,
    required this.cards,
  });
}

class JazmSukoonPart2Data {
  static const String lessonTitleHindi = 'जज़्म यानी सुकून (भाग 2)';
  static const String lessonTitleEnglish = 'Jazm / Sukoon (Part 2)';

  static const String ruleSummaryHindi =
      'सुकून वाले हर्फ़ों को पिछले हर्फ़ से मिलाकर क़ुरआनी शब्दों और वाक्यांशों का अभ्यास करें।';

  static const String ruleSummaryEnglish =
      'Practice Quranic words and phrases by joining sukoon letters smoothly with the preceding letters.';

  // स्क्रीनशॉट (1797530566604.jpeg / पेज 80) के अनुसार दाएँ से बाएँ (RTL) क्रम में पंक्तियाँ
  static const List<JazmSukoonPart2Row> rows = <JazmSukoonPart2Row>[
    // Row 1 (RTL: right to left)
    JazmSukoonPart2Row(
      id: 'row_1',
      cards: <JazmSukoonPart2Item>[
        JazmSukoonPart2Item(
          id: 'r1_tajri',
          arabic: 'تَجْرِي',
          hindiReading: 'तजरी',
          englishReading: 'Tajri',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r1_taqwa',
          arabic: 'تَقْوٰى',
          hindiReading: 'तक़वा',
          englishReading: 'Taqwa',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r1_yughni',
          arabic: 'يُغْنِي',
          hindiReading: 'युग़नी',
          englishReading: 'Yughni',
          kind: JazmPart2CardKind.word,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    JazmSukoonPart2Row(
      id: 'row_2',
      cards: <JazmSukoonPart2Item>[
        JazmSukoonPart2Item(
          id: 'r2_nushirat',
          arabic: 'نُشِرَتْ',
          hindiReading: 'नुशिरत',
          englishReading: 'Nushirat',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r2_rufi_at',
          arabic: 'رُفِعَتْ',
          hindiReading: 'रुफ़िअत',
          englishReading: 'Rufi\'at',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r2_yanqalibu',
          arabic: 'يَنْقَلِبُ',
          hindiReading: 'यनक़लिबु',
          englishReading: 'Yanqalibu',
          kind: JazmPart2CardKind.word,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    JazmSukoonPart2Row(
      id: 'row_3',
      cards: <JazmSukoonPart2Item>[
        JazmSukoonPart2Item(
          id: 'r3_laysa',
          arabic: 'لَيْسَ',
          hindiReading: 'लैसा',
          englishReading: 'Laysa',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r3_hushirat',
          arabic: 'حُشِرَتْ',
          hindiReading: 'ह़ुशिरत',
          englishReading: 'Hushirat',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r3_ya_lamu',
          arabic: 'يَعْلَمُ',
          hindiReading: 'यअलमु',
          englishReading: 'Ya\'lamu',
          kind: JazmPart2CardKind.word,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    JazmSukoonPart2Row(
      id: 'row_4',
      cards: <JazmSukoonPart2Item>[
        JazmSukoonPart2Item(
          id: 'r4_sutihat',
          arabic: 'سُطِحَتْ',
          hindiReading: 'सुतिह़त',
          englishReading: 'Sutihat',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r4_yuwaswisu',
          arabic: 'يُوَسْوِسُ',
          hindiReading: 'युवस्विसु',
          englishReading: 'Yuwaswisu',
          kind: JazmPart2CardKind.word,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    JazmSukoonPart2Row(
      id: 'row_5',
      cards: <JazmSukoonPart2Item>[
        JazmSukoonPart2Item(
          id: 'r5_yusqawna',
          arabic: 'يُسْقَوْنَ',
          hindiReading: 'युस्क़ौना',
          englishReading: 'Yusqawna',
          kind: JazmPart2CardKind.word,
        ),
        JazmSukoonPart2Item(
          id: 'r5_wa_alqat',
          arabic: 'وَاَلْقَتْ',
          hindiReading: 'वअल्क़त',
          englishReading: 'Wa Alqat',
          kind: JazmPart2CardKind.word,
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    JazmSukoonPart2Row(
      id: 'row_6',
      cards: <JazmSukoonPart2Item>[
        JazmSukoonPart2Item(
          id: 'r6_wa_ma_adraaka',
          arabic: 'وَمَا اَدْرٰىكَ',
          hindiReading: 'वमा अदराका',
          englishReading: 'Wa Ma Adraka',
          kind: JazmPart2CardKind.phrase,
        ),
        JazmSukoonPart2Item(
          id: 'r6_min_haythu',
          arabic: 'مِنْ حَيْثُ',
          hindiReading: 'मिन हैसु',
          englishReading: 'Min Haythu',
          kind: JazmPart2CardKind.phrase,
        ),
      ],
    ),
  ];
}
