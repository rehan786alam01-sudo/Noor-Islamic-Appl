enum Takhti6Part2ItemKind {
  word,
  phrase,
  separator,
}

class Takhti6MashqPart2Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final Takhti6Part2ItemKind kind;

  const Takhti6MashqPart2Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.kind,
  });

  bool get isSeparator => kind == Takhti6Part2ItemKind.separator;
}

class Takhti6MashqPart2Line {
  final String id;
  final List<Takhti6MashqPart2Item> items;

  const Takhti6MashqPart2Line({
    required this.id,
    required this.items,
  });
}

class Takhti6MashqPart2Data {
  static const String takhtiTitleHindi = '6 तख़्ती नम्बर';
  static const String takhtiTitleEnglish = 'Takhti Number 6';

  static const String subTitleHindi = 'मस्क हराकात, हुरूफ़े मद्दह, हुरूफ़े लीन (भाग 2)';
  static const String subTitleEnglish =
      'Practice of Harakat, Hurufe Maddah, Hurufe Leen (Part 2)';

  // दाएँ से बाएँ (RTL) क्रम में सभी 7 पंक्तियाँ
  static const List<Takhti6MashqPart2Line> lines = <Takhti6MashqPart2Line>[
    // Line 1 (RTL: right to left)
    Takhti6MashqPart2Line(
      id: 'line_1',
      items: <Takhti6MashqPart2Item>[
        Takhti6MashqPart2Item(
          id: 'l1_yaqulu',
          arabic: 'يَقُولُ',
          hindiReading: 'यक़ूलु',
          englishReading: 'Yaqulu',
          kind: Takhti6Part2ItemKind.word,
        ),
        Takhti6MashqPart2Item(
          id: 'l1_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6Part2ItemKind.separator,
        ),
        Takhti6MashqPart2Item(
          id: 'l1_fa_aqaruha',
          arabic: 'فَعَقَرُوهَا',
          hindiReading: 'फ़अक़रूह़ा',
          englishReading: 'Fa\'aqaruha',
          kind: Takhti6Part2ItemKind.word,
        ),
      ],
    ),

    // Line 2 (RTL: right to left)
    Takhti6MashqPart2Line(
      id: 'line_2',
      items: <Takhti6MashqPart2Item>[
        Takhti6MashqPart2Item(
          id: 'l2_la_yamutu_fiha',
          arabic: 'لَا يَمُوتُ فِيهَا',
          hindiReading: 'ला यमूतु फ़ीहा',
          englishReading: 'La Yamutu Fiha',
          kind: Takhti6Part2ItemKind.phrase,
        ),
      ],
    ),

    // Line 3 (RTL: right to left)
    Takhti6MashqPart2Line(
      id: 'line_3',
      items: <Takhti6MashqPart2Item>[
        Takhti6MashqPart2Item(
          id: 'l3_maribu',
          arabic: 'مَارِبُ',
          hindiReading: 'मारिबु',
          englishReading: 'Maribu',
          kind: Takhti6Part2ItemKind.word,
        ),
        Takhti6MashqPart2Item(
          id: 'l3_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6Part2ItemKind.separator,
        ),
        Takhti6MashqPart2Item(
          id: 'l3_yawma_yarawnaha',
          arabic: 'يَوْمَ يَرَوْنَهَا',
          hindiReading: 'यौम यरौन्ह़ा',
          englishReading: 'Yawma Yarawnaha',
          kind: Takhti6Part2ItemKind.phrase,
        ),
      ],
    ),

    // Line 4 (RTL: right to left)
    Takhti6MashqPart2Line(
      id: 'line_4',
      items: <Takhti6MashqPart2Item>[
        Takhti6MashqPart2Item(
          id: 'l4_wa_sahibatihi',
          arabic: 'وَصَاحِبَتِهِ',
          hindiReading: 'वसाहि़बतिह़ी',
          englishReading: 'Wa Sahibatihi',
          kind: Takhti6Part2ItemKind.word,
        ),
      ],
    ),

    // Line 5 (RTL: right to left)
    Takhti6MashqPart2Line(
      id: 'line_5',
      items: <Takhti6MashqPart2Item>[
        Takhti6MashqPart2Item(
          id: 'l5_dhalika',
          arabic: 'ذٰلِكَ',
          hindiReading: 'ज़ालिका',
          englishReading: 'Dhalika',
          kind: Takhti6Part2ItemKind.word,
        ),
        Takhti6MashqPart2Item(
          id: 'l5_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6Part2ItemKind.separator,
        ),
        Takhti6MashqPart2Item(
          id: 'l5_faqala',
          arabic: 'فَقَالَ',
          hindiReading: 'फ़क़ाला',
          englishReading: 'Faqala',
          kind: Takhti6Part2ItemKind.word,
        ),
      ],
    ),

    // Line 6 (RTL: right to left)
    Takhti6MashqPart2Line(
      id: 'line_6',
      items: <Takhti6MashqPart2Item>[
        Takhti6MashqPart2Item(
          id: 'l6_hafidhina',
          arabic: 'حَافِظِينَ',
          hindiReading: 'हा़फ़िज़ीना',
          englishReading: 'Hafidhina',
          kind: Takhti6Part2ItemKind.word,
        ),
      ],
    ),

    // Line 7 (RTL: right to left)
    Takhti6MashqPart2Line(
      id: 'line_7',
      items: <Takhti6MashqPart2Item>[
        Takhti6MashqPart2Item(
          id: 'l7_wa_utiya_kitabahu',
          arabic: 'وَاُوْتِىَ كِتٰبَهٗ',
          hindiReading: 'वऊतिया किताबह़ू',
          englishReading: 'Wa Utiya Kitabahu',
          kind: Takhti6Part2ItemKind.phrase,
        ),
      ],
    ),
  ];
}
