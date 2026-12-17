class HalfLetterPart3Item {
  final String id;
  final String arabic;
  final String hindiHint;
  final String englishHint;

  const HalfLetterPart3Item({
    required this.id,
    required this.arabic,
    required this.hindiHint,
    required this.englishHint,
  });
}

class HalfLetterPart3Row {
  final String id;
  final List<HalfLetterPart3Item> cards;

  const HalfLetterPart3Row({
    required this.id,
    required this.cards,
  });
}

class HalfLettersPart3Data {
  // स्क्रीनशॉट (1000197369.jpg) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 6 पंक्तियाँ
  static const List<HalfLetterPart3Row> rows = <HalfLetterPart3Row>[
    // Row 1 (RTL: right to left)
    HalfLetterPart3Row(
      id: 'row_1',
      cards: <HalfLetterPart3Item>[
        HalfLetterPart3Item(
          id: 'r1_dal',
          arabic: 'د',
          hindiHint: 'दाल',
          englishHint: 'Dal',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    HalfLetterPart3Row(
      id: 'row_2',
      cards: <HalfLetterPart3Item>[
        HalfLetterPart3Item(
          id: 'r2_dhal',
          arabic: 'ذ',
          hindiHint: 'ज़ाल',
          englishHint: 'Dhal',
        ),
        HalfLetterPart3Item(
          id: 'r2_ya',
          arabic: 'ى',
          hindiHint: 'या',
          englishHint: 'Ya',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    HalfLetterPart3Row(
      id: 'row_3',
      cards: <HalfLetterPart3Item>[
        HalfLetterPart3Item(
          id: 'r3_za',
          arabic: 'ز',
          hindiHint: 'ज़ा',
          englishHint: 'Za',
        ),
        HalfLetterPart3Item(
          id: 'r3_jeem_dal',
          arabic: 'جد',
          hindiHint: 'जीम दाल',
          englishHint: 'Jeem-Dal',
        ),
        HalfLetterPart3Item(
          id: 'r3_kha_dhal',
          arabic: 'خذ',
          hindiHint: 'ख़ा ज़ाल',
          englishHint: 'Kha-Dhal',
        ),
        HalfLetterPart3Item(
          id: 'r3_jeem_ra',
          arabic: 'جر',
          hindiHint: 'जीम रा',
          englishHint: 'Jeem-Ra',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    HalfLetterPart3Row(
      id: 'row_4',
      cards: <HalfLetterPart3Item>[
        HalfLetterPart3Item(
          id: 'r4_kha_za',
          arabic: 'خز',
          hindiHint: 'ख़ा ज़ा',
          englishHint: 'Kha-Za',
        ),
        HalfLetterPart3Item(
          id: 'r4_ya_ra',
          arabic: 'ير',
          hindiHint: 'या रा',
          englishHint: 'Ya-Ra',
        ),
        HalfLetterPart3Item(
          id: 'r4_ta_za',
          arabic: 'تز',
          hindiHint: 'ता ज़ा',
          englishHint: 'Ta-Za',
        ),
        HalfLetterPart3Item(
          id: 'r4_meem_dal',
          arabic: 'مد',
          hindiHint: 'मीम दाल',
          englishHint: 'Meem-Dal',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    HalfLetterPart3Row(
      id: 'row_5',
      cards: <HalfLetterPart3Item>[
        HalfLetterPart3Item(
          id: 'r5_kaf_dhal',
          arabic: 'كذ',
          hindiHint: 'काफ़ ज़ाल',
          englishHint: 'Kaf-Dhal',
        ),
        HalfLetterPart3Item(
          id: 'r5_fa_ra',
          arabic: 'فر',
          hindiHint: 'फ़ा रा',
          englishHint: 'Fa-Ra',
        ),
        HalfLetterPart3Item(
          id: 'r5_meem_za',
          arabic: 'مز',
          hindiHint: 'मीम ज़ा',
          englishHint: 'Meem-Za',
        ),
        HalfLetterPart3Item(
          id: 'r5_seen',
          arabic: 'س',
          hindiHint: 'सीन',
          englishHint: 'Seen',
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    HalfLetterPart3Row(
      id: 'row_6',
      cards: <HalfLetterPart3Item>[
        HalfLetterPart3Item(
          id: 'r6_sheen',
          arabic: 'ش',
          hindiHint: 'शीन',
          englishHint: 'Sheen',
        ),
        HalfLetterPart3Item(
          id: 'r6_sad',
          arabic: 'ص',
          hindiHint: 'स्वाद',
          englishHint: 'Sad',
        ),
        HalfLetterPart3Item(
          id: 'r6_dad',
          arabic: 'ض',
          hindiHint: 'ज़्वाद',
          englishHint: 'Dad',
        ),
        HalfLetterPart3Item(
          id: 'r6_za_letter',
          arabic: 'ظ',
          hindiHint: 'ज़ोआ',
          englishHint: 'Za (Dha)',
        ),
      ],
    ),
  ];
}
