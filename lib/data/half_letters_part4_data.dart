class HalfLetterPart4Item {
  final String id;
  final String arabic;
  final String hindiHint;
  final String englishHint;

  const HalfLetterPart4Item({
    required this.id,
    required this.arabic,
    required this.hindiHint,
    required this.englishHint,
  });
}

class HalfLetterPart4Row {
  final String id;
  final List<HalfLetterPart4Item> cards;

  const HalfLetterPart4Row({
    required this.id,
    required this.cards,
  });
}

class HalfLettersPart4Data {
  // स्क्रीनशॉट (1000197367.jpg) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 6 पंक्तियाँ
  static const List<HalfLetterPart4Row> rows = <HalfLetterPart4Row>[
    // Row 1 (RTL: right to left)
    HalfLetterPart4Row(
      id: 'row_1',
      cards: <HalfLetterPart4Item>[
        HalfLetterPart4Item(
          id: 'r1_sad_lam',
          arabic: 'صل',
          hindiHint: 'स्वाद लाम',
          englishHint: 'Sad-Lam',
        ),
        HalfLetterPart4Item(
          id: 'r1_sheen_lam',
          arabic: 'شل',
          hindiHint: 'शीन लाम',
          englishHint: 'Sheen-Lam',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    HalfLetterPart4Row(
      id: 'row_2',
      cards: <HalfLetterPart4Item>[
        HalfLetterPart4Item(
          id: 'r2_dad_alif',
          arabic: 'ضا',
          hindiHint: 'ज़्वाद अलिफ़',
          englishHint: 'Dad-Alif',
        ),
        HalfLetterPart4Item(
          id: 'r2_seen_ra',
          arabic: 'سر',
          hindiHint: 'सीन रा',
          englishHint: 'Seen-Ra',
        ),
        HalfLetterPart4Item(
          id: 'r2_sheen_qaf',
          arabic: 'شق',
          hindiHint: 'शीन क़ाफ़',
          englishHint: 'Sheen-Qaf',
        ),
        HalfLetterPart4Item(
          id: 'r2_dad_ya',
          arabic: 'ضى',
          hindiHint: 'ज़्वाद या',
          englishHint: 'Dad-Ya',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    HalfLetterPart4Row(
      id: 'row_3',
      cards: <HalfLetterPart4Item>[
        HalfLetterPart4Item(
          id: 'r3_za_alif',
          arabic: 'ظا',
          hindiHint: 'ज़ोआ अलिफ़',
          englishHint: 'Za-Alif',
        ),
        HalfLetterPart4Item(
          id: 'r3_waw_hamza',
          arabic: 'ؤ',
          hindiHint: 'वाव हमज़ा',
          englishHint: 'Waw-Hamza',
        ),
        HalfLetterPart4Item(
          id: 'r3_ghayn',
          arabic: 'غ',
          hindiHint: 'ग़ैन',
          englishHint: 'Ghayn',
        ),
        HalfLetterPart4Item(
          id: 'r3_hamza',
          arabic: 'ء',
          hindiHint: 'हमज़ा',
          englishHint: 'Hamza',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    HalfLetterPart4Row(
      id: 'row_4',
      cards: <HalfLetterPart4Item>[
        HalfLetterPart4Item(
          id: 'r4_ayn_za',
          arabic: 'عز',
          hindiHint: 'ऐन ज़ा',
          englishHint: '\'Ayn-Za',
        ),
        HalfLetterPart4Item(
          id: 'r4_ghayn_ra',
          arabic: 'غر',
          hindiHint: 'ग़ैन रा',
          englishHint: 'Ghayn-Ra',
        ),
        HalfLetterPart4Item(
          id: 'r4_sad_ayn',
          arabic: 'صع',
          hindiHint: 'स्वाद ऐन',
          englishHint: 'Sad-\'Ayn',
        ),
        HalfLetterPart4Item(
          id: 'r4_dad_ghayn',
          arabic: 'ضغ',
          hindiHint: 'ज़्वाद ग़ैन',
          englishHint: 'Dad-Ghayn',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    HalfLetterPart4Row(
      id: 'row_5',
      cards: <HalfLetterPart4Item>[
        HalfLetterPart4Item(
          id: 'r5_ba_ayn_dal',
          arabic: 'بعد',
          hindiHint: 'बा ऐन दाल',
          englishHint: 'Ba-\'Ayn-Dal',
        ),
        HalfLetterPart4Item(
          id: 'r5_ta_ghayn_dal',
          arabic: 'تغد',
          hindiHint: 'ता ग़ैन दाल',
          englishHint: 'Ta-Ghayn-Dal',
        ),
        HalfLetterPart4Item(
          id: 'r5_ya_hamza',
          arabic: 'ئ',
          hindiHint: 'या हमज़ा',
          englishHint: 'Ya-Hamza',
        ),
        HalfLetterPart4Item(
          id: 'r5_alif_hamza',
          arabic: 'أ',
          hindiHint: 'अलिफ़ हमज़ा',
          englishHint: 'Alif-Hamza',
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    HalfLetterPart4Row(
      id: 'row_6',
      cards: <HalfLetterPart4Item>[
        HalfLetterPart4Item(
          id: 'r6_ta_ba',
          arabic: 'طب',
          hindiHint: 'तोआ बा',
          englishHint: 'Ta-Ba',
        ),
        HalfLetterPart4Item(
          id: 'r6_seen_lam',
          arabic: 'سل',
          hindiHint: 'सीन लाम',
          englishHint: 'Seen-Lam',
        ),
      ],
    ),
  ];
}
