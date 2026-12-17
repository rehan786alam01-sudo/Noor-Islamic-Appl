class HalfLetterPart2Item {
  final String id;
  final String arabic;
  final String hindiHint;
  final String englishHint;

  const HalfLetterPart2Item({
    required this.id,
    required this.arabic,
    required this.hindiHint,
    required this.englishHint,
  });
}

class HalfLetterPart2Row {
  final String id;
  final List<HalfLetterPart2Item> cards;

  const HalfLetterPart2Row({
    required this.id,
    required this.cards,
  });
}

class HalfLettersPart2Data {
  // स्क्रीनशॉट के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी पंक्तियाँ
  static const List<HalfLetterPart2Row> rows = <HalfLetterPart2Row>[
    // Row 1 (RTL: right to left)
    HalfLetterPart2Row(
      id: 'row_1',
      cards: <HalfLetterPart2Item>[
        HalfLetterPart2Item(
          id: 'r1_noon_ha',
          arabic: 'نح',
          hindiHint: 'नून हा',
          englishHint: 'Noon-Ha',
        ),
        HalfLetterPart2Item(
          id: 'r1_ya_ha',
          arabic: 'يح',
          hindiHint: 'या हा',
          englishHint: 'Ya-Ha',
        ),
        HalfLetterPart2Item(
          id: 'r1_ba_jeem',
          arabic: 'بج',
          hindiHint: 'बा जीम',
          englishHint: 'Ba-Jeem',
        ),
        HalfLetterPart2Item(
          id: 'r1_ba_meem',
          arabic: 'بم',
          hindiHint: 'बा मीम',
          englishHint: 'Ba-Meem',
        ),
        HalfLetterPart2Item(
          id: 'r1_ya_meem',
          arabic: 'يم',
          hindiHint: 'या मीम',
          englishHint: 'Ya-Meem',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    HalfLetterPart2Row(
      id: 'row_2',
      cards: <HalfLetterPart2Item>[
        HalfLetterPart2Item(
          id: 'r2_noon_meem',
          arabic: 'نم',
          hindiHint: 'नून मीम',
          englishHint: 'Noon-Meem',
        ),
        HalfLetterPart2Item(
          id: 'r2_ta_meem',
          arabic: 'تم',
          hindiHint: 'ता मीम',
          englishHint: 'Ta-Meem',
        ),
        HalfLetterPart2Item(
          id: 'r2_tha_meem',
          arabic: 'ثم',
          hindiHint: 'सा मीम',
          englishHint: 'Tha-Meem',
        ),
        HalfLetterPart2Item(
          id: 'r2_ba_ya',
          arabic: 'بى',
          hindiHint: 'बा या',
          englishHint: 'Ba-Ya',
        ),
        HalfLetterPart2Item(
          id: 'r2_ya_ya',
          arabic: 'يى',
          hindiHint: 'या या',
          englishHint: 'Ya-Ya',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    HalfLetterPart2Row(
      id: 'row_3',
      cards: <HalfLetterPart2Item>[
        HalfLetterPart2Item(
          id: 'r3_noon_ya',
          arabic: 'نى',
          hindiHint: 'नून या',
          englishHint: 'Noon-Ya',
        ),
        HalfLetterPart2Item(
          id: 'r3_ta_ya',
          arabic: 'تى',
          hindiHint: 'ता या',
          englishHint: 'Ta-Ya',
        ),
        HalfLetterPart2Item(
          id: 'r3_tha_ya',
          arabic: 'ثى',
          hindiHint: 'सा या',
          englishHint: 'Tha-Ya',
        ),
        HalfLetterPart2Item(
          id: 'r3_noon_ba_lam',
          arabic: 'نبل',
          hindiHint: 'नून बा लाम',
          englishHint: 'Noon-Ba-Lam',
        ),
        HalfLetterPart2Item(
          id: 'r3_ta_noon_lam',
          arabic: 'تنل',
          hindiHint: 'ता नून लाम',
          englishHint: 'Ta-Noon-Lam',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    HalfLetterPart2Row(
      id: 'row_4',
      cards: <HalfLetterPart2Item>[
        HalfLetterPart2Item(
          id: 'r4_ba_ya_lam',
          arabic: 'بيل',
          hindiHint: 'बा या लाम',
          englishHint: 'Ba-Ya-Lam',
        ),
        HalfLetterPart2Item(
          id: 'r4_ya_ta_lam',
          arabic: 'يتل',
          hindiHint: 'या ता लाम',
          englishHint: 'Ya-Ta-Lam',
        ),
        HalfLetterPart2Item(
          id: 'r4_tha_tha_lam',
          arabic: 'ثثل',
          hindiHint: 'सा सा लाम',
          englishHint: 'Tha-Tha-Lam',
        ),
        HalfLetterPart2Item(
          id: 'r4_noon_ba_noon',
          arabic: 'نبن',
          hindiHint: 'नून बा नून',
          englishHint: 'Noon-Ba-Noon',
        ),
        HalfLetterPart2Item(
          id: 'r4_ba_noon_noon',
          arabic: 'بنن',
          hindiHint: 'बा नून नून',
          englishHint: 'Ba-Noon-Noon',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    HalfLetterPart2Row(
      id: 'row_5',
      cards: <HalfLetterPart2Item>[
        HalfLetterPart2Item(
          id: 'r5_ta_ya_noon',
          arabic: 'تين',
          hindiHint: 'ता या नून',
          englishHint: 'Ta-Ya-Noon',
        ),
        HalfLetterPart2Item(
          id: 'r5_ya_ta_noon',
          arabic: 'يتن',
          hindiHint: 'या ता नून',
          englishHint: 'Ya-Ta-Noon',
        ),
        HalfLetterPart2Item(
          id: 'r5_noon_ta_ya',
          arabic: 'نتى',
          hindiHint: 'नून ता या',
          englishHint: 'Noon-Ta-Ya',
        ),
        HalfLetterPart2Item(
          id: 'r5_ba_tha_ya',
          arabic: 'بثى',
          hindiHint: 'बा सा या',
          englishHint: 'Ba-Tha-Ya',
        ),
        HalfLetterPart2Item(
          id: 'r5_ya_noon_ba',
          arabic: 'ينب',
          hindiHint: 'या नून बा',
          englishHint: 'Ya-Noon-Ba',
        ),
      ],
    ),
  ];
}
