enum MashqSukoonItemKind {
  word,
  phrase,
}

class MashqSukoonCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final MashqSukoonItemKind kind;

  const MashqSukoonCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.kind,
  });
}

class MashqSukoonRow {
  final String id;
  final List<MashqSukoonCardItem> cards;

  const MashqSukoonRow({
    required this.id,
    required this.cards,
  });
}

class MashqSukoonJazmData {
  static const String lessonTitleHindi = 'मस्क सुकून जज़्म';
  static const String lessonTitleEnglish = 'Practice of Sukoon & Jazm';

  static const String ruleSummaryHindi =
      'सुकून और जज़्म वाले हर्फ़ों को पिछले हर्फ़ों से जोड़कर क़ुरआनी शब्दों व वाक्यांशों का सही उच्चारण करें।';

  static const String ruleSummaryEnglish =
      'Practice accurate pronunciation of Quranic words and phrases with sukoon and jazm letters.';

  // स्क्रीनशॉट (1797530650741.jpeg / पेज 81) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 6 पंक्तियाँ (कुल 9 कार्ड्स)
  static const List<MashqSukoonRow> rows = <MashqSukoonRow>[
    // Row 1 (RTL: right to left)
    MashqSukoonRow(
      id: 'row_1',
      cards: <MashqSukoonCardItem>[
        MashqSukoonCardItem(
          id: 'r1_wa_taqwaha',
          arabic: 'وَتَقْوٰهَا',
          hindiReading: 'वतक़्वाह़ा',
          englishReading: 'Wa Taqwaha',
          kind: MashqSukoonItemKind.word,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    MashqSukoonRow(
      id: 'row_2',
      cards: <MashqSukoonCardItem>[
        MashqSukoonCardItem(
          id: 'r2_alam_nashrah',
          arabic: 'اَلَمْ نَشْرَحْ',
          hindiReading: 'अलम नशरह़',
          englishReading: 'Alam Nashrah',
          kind: MashqSukoonItemKind.phrase,
        ),
        MashqSukoonCardItem(
          id: 'r2_laka_sadraka',
          arabic: 'لَكَ صَدْرَكَ',
          hindiReading: 'लका सद्रका',
          englishReading: 'Laka Sadraka',
          kind: MashqSukoonItemKind.phrase,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    MashqSukoonRow(
      id: 'row_3',
      cards: <MashqSukoonCardItem>[
        MashqSukoonCardItem(
          id: 'r3_hal_ataka',
          arabic: 'هَلْ اَتٰكَ',
          hindiReading: 'हल अताका',
          englishReading: 'Hal Ataka',
          kind: MashqSukoonItemKind.phrase,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    MashqSukoonRow(
      id: 'row_4',
      cards: <MashqSukoonCardItem>[
        MashqSukoonCardItem(
          id: 'r4_falahum',
          arabic: 'فَلَهُمْ',
          hindiReading: 'फ़लह़ुम',
          englishReading: 'Falahum',
          kind: MashqSukoonItemKind.word,
        ),
        MashqSukoonCardItem(
          id: 'r4_ajrun_ghayru',
          arabic: 'اَجْرٌ غَيْرُ',
          hindiReading: 'अजरुन् ग़ैरु',
          englishReading: 'Ajrun Ghayru',
          kind: MashqSukoonItemKind.phrase,
        ),
        MashqSukoonCardItem(
          id: 'r4_mamnunin',
          arabic: 'مَمْنُونٍ',
          hindiReading: 'ममनूनिन्',
          englishReading: 'Mamnunin',
          kind: MashqSukoonItemKind.word,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    MashqSukoonRow(
      id: 'row_5',
      cards: <MashqSukoonCardItem>[
        MashqSukoonCardItem(
          id: 'r5_iqra',
          arabic: 'اِقْرَاْ',
          hindiReading: 'इक़रा',
          englishReading: 'Iqra',
          kind: MashqSukoonItemKind.word,
        ),
        MashqSukoonCardItem(
          id: 'r5_tatuna',
          arabic: 'تَاْتُونَ',
          hindiReading: 'तअतूना',
          englishReading: 'Ta\'tuna',
          kind: MashqSukoonItemKind.word,
        ),
        MashqSukoonCardItem(
          id: 'r5_yatika',
          arabic: 'يَاْتِيكَ',
          hindiReading: 'यअतीका',
          englishReading: 'Ya\'tika',
          kind: MashqSukoonItemKind.word,
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    MashqSukoonRow(
      id: 'row_6',
      cards: <MashqSukoonCardItem>[
        MashqSukoonCardItem(
          id: 'r6_yamuruna',
          arabic: 'يَاْمُرُونَ',
          hindiReading: 'यअमुरूना',
          englishReading: 'Ya\'muruna',
          kind: MashqSukoonItemKind.word,
        ),
      ],
    ),
  ];
}
