class HalfLetterPart5Item {
  final String id;
  final String arabic;
  final String hindiHint;
  final String englishHint;

  const HalfLetterPart5Item({
    required this.id,
    required this.arabic,
    required this.hindiHint,
    required this.englishHint,
  });
}

class HalfLetterPart5Row {
  final String id;
  final List<HalfLetterPart5Item> cards;

  const HalfLetterPart5Row({
    required this.id,
    required this.cards,
  });
}

class HalfLettersPart5Data {
  static const String landmarkTitleHindi = 'मस्जिद ए-नबवी';
  static const String landmarkTitleEnglish = 'Masjid al-Nabawi';

  // स्क्रीनशॉट (1797528886540.jpeg / पेज 25) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 3 पंक्तियाँ
  static const List<HalfLetterPart5Row> rows = <HalfLetterPart5Row>[
    // Row 1 (RTL: right to left)
    HalfLetterPart5Row(
      id: 'row_1',
      cards: <HalfLetterPart5Item>[
        HalfLetterPart5Item(
          id: 'r1_fa',
          arabic: 'ف',
          hindiHint: 'फ़ा',
          englishHint: 'Fa',
        ),
        HalfLetterPart5Item(
          id: 'r1_qaf',
          arabic: 'ق',
          hindiHint: 'क़ाफ़',
          englishHint: 'Qaf',
        ),
        HalfLetterPart5Item(
          id: 'r1_waw',
          arabic: 'و',
          hindiHint: 'वाव',
          englishHint: 'Waw',
        ),
        HalfLetterPart5Item(
          id: 'r1_meem',
          arabic: 'م',
          hindiHint: 'मीम',
          englishHint: 'Meem',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    HalfLetterPart5Row(
      id: 'row_2',
      cards: <HalfLetterPart5Item>[
        HalfLetterPart5Item(
          id: 'r2_qaf_waw',
          arabic: 'قو',
          hindiHint: 'क़ाफ़ वाव',
          englishHint: 'Qaf-Waw',
        ),
        HalfLetterPart5Item(
          id: 'r2_fa_waw',
          arabic: 'فو',
          hindiHint: 'फ़ा वाव',
          englishHint: 'Fa-Waw',
        ),
        HalfLetterPart5Item(
          id: 'r2_fa_qaf_lam',
          arabic: 'فقل',
          hindiHint: 'फ़ा क़ाफ़ लाम',
          englishHint: 'Fa-Qaf-Lam',
        ),
        HalfLetterPart5Item(
          id: 'r2_qaf_fa_lam',
          arabic: 'قفل',
          hindiHint: 'क़ाफ़ फ़ा लाम',
          englishHint: 'Qaf-Fa-Lam',
        ),
        HalfLetterPart5Item(
          id: 'r2_ya_fa',
          arabic: 'يف',
          hindiHint: 'या फ़ा',
          englishHint: 'Ya-Fa',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    HalfLetterPart5Row(
      id: 'row_3',
      cards: <HalfLetterPart5Item>[
        HalfLetterPart5Item(
          id: 'r3_ha_meem',
          arabic: 'حم',
          hindiHint: 'हा मीम',
          englishHint: 'Ha-Meem',
        ),
        HalfLetterPart5Item(
          id: 'r3_kaf_meem',
          arabic: 'كم',
          hindiHint: 'काफ़ मीम',
          englishHint: 'Kaf-Meem',
        ),
        HalfLetterPart5Item(
          id: 'r3_lam_meem',
          arabic: 'لم',
          hindiHint: 'लाम मीम',
          englishHint: 'Lam-Meem',
        ),
        HalfLetterPart5Item(
          id: 'r3_ta_meem',
          arabic: 'تم',
          hindiHint: 'ता मीम',
          englishHint: 'Ta-Meem',
        ),
        HalfLetterPart5Item(
          id: 'r3_ta_ba_ta',
          arabic: 'تبت',
          hindiHint: 'ता बा ता',
          englishHint: 'Ta-Ba-Ta',
        ),
      ],
    ),
  ];
}
