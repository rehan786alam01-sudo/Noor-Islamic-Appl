class AbhyasYaLeenWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasYaLeenWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasYaLeenLine {
  final String id;
  final List<AbhyasYaLeenWordItem> words;

  const AbhyasYaLeenLine({
    required this.id,
    required this.words,
  });
}

class AbhyasYaLeenHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasYaLeenHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasYaLeenWordsData {
  // नीचे वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasYaLeenHijjeNote hijjeNote = AbhyasYaLeenHijjeNote(
    title: 'हिज्जे',
    hindiRule: 'हमज़ा या ज़बर अइ - नून ज़बर ना - अइना',
    englishRule: 'Hamza Ya Zabar Ai - Noon Zabar Na - Aina',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 5 पंक्तियाँ
  static const List<AbhyasYaLeenLine> lines = <AbhyasYaLeenLine>[
    // Line 1 (RTL: right to left)
    AbhyasYaLeenLine(
      id: 'line_1',
      words: <AbhyasYaLeenWordItem>[
        AbhyasYaLeenWordItem(
          id: 'aina',
          arabic: 'اَيْنَ',
          hindiReading: 'अइना',
          englishReading: 'Aina',
          hasStar: true,
        ),
        AbhyasYaLeenWordItem(
          id: 'saifu',
          arabic: 'صَيْفُ',
          hindiReading: 'सैफ़ू',
          englishReading: 'Saifu',
        ),
        AbhyasYaLeenWordItem(
          id: 'abawaihi',
          arabic: 'اَبَوَيْهِ',
          hindiReading: 'अबवैहि',
          englishReading: 'Abawaihi',
        ),
      ],
    ),

    // Line 2 (RTL: right to left)
    AbhyasYaLeenLine(
      id: 'line_2',
      words: <AbhyasYaLeenWordItem>[
        AbhyasYaLeenWordItem(
          id: 'yalaitani',
          arabic: 'يَلَيْتَنِي',
          hindiReading: 'यलैतनी',
          englishReading: 'Yalaitani',
        ),
        AbhyasYaLeenWordItem(
          id: 'awhaita',
          arabic: 'اَوْحَيْتَ',
          hindiReading: 'अउहैता',
          englishReading: 'Awhaita',
        ),
        AbhyasYaLeenWordItem(
          id: 'ainaini',
          arabic: 'عَيْنَيْنِ',
          hindiReading: 'ऐनैन',
          englishReading: '\'Ainaini',
        ),
      ],
    ),

    // Line 3 (RTL: right to left)
    AbhyasYaLeenLine(
      id: 'line_3',
      words: <AbhyasYaLeenWordItem>[
        AbhyasYaLeenWordItem(
          id: 'la_raiba',
          arabic: 'لَا رَيْبَ',
          hindiReading: 'ला रैबा',
          englishReading: 'La Raiba',
        ),
        AbhyasYaLeenWordItem(
          id: 'ghairi',
          arabic: 'غَيْرِي',
          hindiReading: 'ग़ैरी',
          englishReading: 'Ghairi',
        ),
        AbhyasYaLeenWordItem(
          id: 'baina_yadaihi',
          arabic: 'بَيْنَ يَدَيْهِ',
          hindiReading: 'बैन यदैहि',
          englishReading: 'Baina Yadaihi',
        ),
      ],
    ),

    // Line 4 (RTL: right to left)
    AbhyasYaLeenLine(
      id: 'line_4',
      words: <AbhyasYaLeenWordItem>[
        AbhyasYaLeenWordItem(
          id: 'yunaduna',
          arabic: 'يُنَادُونَ',
          hindiReading: 'युनादून',
          englishReading: 'Yunaduna',
        ),
        AbhyasYaLeenWordItem(
          id: 'haihata',
          arabic: 'هَيْهَاتَ',
          hindiReading: 'हैहाता',
          englishReading: 'Haihata',
        ),
        AbhyasYaLeenWordItem(
          id: 'awjasa',
          arabic: 'اَوْجَسَ',
          hindiReading: 'अउजसा',
          englishReading: 'Awjasa',
        ),
      ],
    ),

    // Line 5 (RTL: right to left)
    AbhyasYaLeenLine(
      id: 'line_5',
      words: <AbhyasYaLeenWordItem>[
        AbhyasYaLeenWordItem(
          id: 'sulaimanu',
          arabic: 'سُلَيْمٰنُ',
          hindiReading: 'सुलैमानु',
          englishReading: 'Sulaimanu',
        ),
        AbhyasYaLeenWordItem(
          id: 'fataalaina',
          arabic: 'فَتَعَالَيْنَ',
          hindiReading: 'फ़तआलैना',
          englishReading: 'Fata\'alaina',
        ),
      ],
    ),
  ];
}
