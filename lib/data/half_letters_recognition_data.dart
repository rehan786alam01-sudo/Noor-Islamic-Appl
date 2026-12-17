class HalfLetterCardItem {
  final String id;
  final String? arabic;
  final String hindiHint;
  final String englishHint;
  final bool isEmptySlot;

  const HalfLetterCardItem({
    required this.id,
    this.arabic,
    required this.hindiHint,
    required this.englishHint,
    this.isEmptySlot = false,
  });
}

class HalfLetterRow {
  final String id;
  final List<HalfLetterCardItem> cards;

  const HalfLetterRow({
    required this.id,
    required this.cards,
  });
}

class HalfLettersRecognitionData {
  // स्क्रीनशॉट के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 8 पंक्तियाँ
  static const List<HalfLetterRow> rows = <HalfLetterRow>[
    // Row 1 (RTL: right to left)
    HalfLetterRow(
      id: 'row_1',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r1_alif',
          arabic: 'ا',
          hindiHint: 'अलिफ़',
          englishHint: 'Alif',
        ),
        HalfLetterCardItem(
          id: 'r1_lam',
          arabic: 'ل',
          hindiHint: 'लाम',
          englishHint: 'Lam',
        ),
        HalfLetterCardItem(
          id: 'r1_lam_alif_1',
          arabic: 'لا',
          hindiHint: 'लाम अलिफ़',
          englishHint: 'Lam-Alif',
        ),
        HalfLetterCardItem(
          id: 'r1_jeem_alif',
          arabic: 'جا',
          hindiHint: 'जीम अलिफ़',
          englishHint: 'Jeem-Alif',
        ),
        HalfLetterCardItem(
          id: 'r1_lam_alif_2',
          arabic: 'لا',
          hindiHint: 'लाम अलिफ़',
          englishHint: 'Lam-Alif',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    HalfLetterRow(
      id: 'row_2',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r2_meem_alif',
          arabic: 'ما',
          hindiHint: 'मीम अलिफ़',
          englishHint: 'Meem-Alif',
        ),
        HalfLetterCardItem(
          id: 'r2_empty_1',
          arabic: null,
          hindiHint: 'खाली',
          englishHint: 'Empty',
          isEmptySlot: true,
        ),
        HalfLetterCardItem(
          id: 'r2_ba_alif',
          arabic: 'با',
          hindiHint: 'बा अलिफ़',
          englishHint: 'Ba-Alif',
        ),
        HalfLetterCardItem(
          id: 'r2_empty_2',
          arabic: null,
          hindiHint: 'खाली',
          englishHint: 'Empty',
          isEmptySlot: true,
        ),
        HalfLetterCardItem(
          id: 'r2_lam_jeem',
          arabic: 'لج',
          hindiHint: 'लाम जीम',
          englishHint: 'Lam-Jeem',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    HalfLetterRow(
      id: 'row_3',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r3_lam_alif',
          arabic: 'لا',
          hindiHint: 'लाम अलिफ़',
          englishHint: 'Lam-Alif',
        ),
        HalfLetterCardItem(
          id: 'r3_lam_ba',
          arabic: 'لب',
          hindiHint: 'लाम बा',
          englishHint: 'Lam-Ba',
        ),
        HalfLetterCardItem(
          id: 'r3_empty_1',
          arabic: null,
          hindiHint: 'खाली',
          englishHint: 'Empty',
          isEmptySlot: true,
        ),
        HalfLetterCardItem(
          id: 'r3_ba_lam_ba',
          arabic: 'بلب',
          hindiHint: 'बा लाम बा',
          englishHint: 'Ba-Lam-Ba',
        ),
        HalfLetterCardItem(
          id: 'r3_kaf',
          arabic: 'ك',
          hindiHint: 'काफ़',
          englishHint: 'Kaf',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    HalfLetterRow(
      id: 'row_4',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r4_ya',
          arabic: 'ى',
          hindiHint: 'या',
          englishHint: 'Ya',
        ),
        HalfLetterCardItem(
          id: 'r4_kaf',
          arabic: 'ك',
          hindiHint: 'काफ़',
          englishHint: 'Kaf',
        ),
        HalfLetterCardItem(
          id: 'r4_kaf_ba',
          arabic: 'كب',
          hindiHint: 'काफ़ बा',
          englishHint: 'Kaf-Ba',
        ),
        HalfLetterCardItem(
          id: 'r4_kaf_ta',
          arabic: 'كت',
          hindiHint: 'काफ़ ता',
          englishHint: 'Kaf-Ta',
        ),
        HalfLetterCardItem(
          id: 'r4_kaf_alif',
          arabic: 'كا',
          hindiHint: 'काफ़ अलिफ़',
          englishHint: 'Kaf-Alif',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    HalfLetterRow(
      id: 'row_5',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r5_kaf_alif',
          arabic: 'كا',
          hindiHint: 'काफ़ अलिफ़',
          englishHint: 'Kaf-Alif',
        ),
        HalfLetterCardItem(
          id: 'r5_ba_kaf_ta',
          arabic: 'بكت',
          hindiHint: 'बा काफ़ ता',
          englishHint: 'Ba-Kaf-Ta',
        ),
        HalfLetterCardItem(
          id: 'r5_ta_kaf_ta',
          arabic: 'تكت',
          hindiHint: 'ता काफ़ ता',
          englishHint: 'Ta-Kaf-Ta',
        ),
        HalfLetterCardItem(
          id: 'r5_ba',
          arabic: 'ب',
          hindiHint: 'बा',
          englishHint: 'Ba',
        ),
        HalfLetterCardItem(
          id: 'r5_ta',
          arabic: 'ت',
          hindiHint: 'ता',
          englishHint: 'Ta',
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    HalfLetterRow(
      id: 'row_6',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r6_ta_seen',
          arabic: 'تس',
          hindiHint: 'ता सीन',
          englishHint: 'Ta-Seen',
        ),
        HalfLetterCardItem(
          id: 'r6_noon_seen',
          arabic: 'نس',
          hindiHint: 'नून सीन',
          englishHint: 'Noon-Seen',
        ),
        HalfLetterCardItem(
          id: 'r6_ta_ha',
          arabic: 'تح',
          hindiHint: 'ता हा',
          englishHint: 'Ta-Ha',
        ),
        HalfLetterCardItem(
          id: 'r6_ba_alif',
          arabic: 'با',
          hindiHint: 'बा अलिफ़',
          englishHint: 'Ba-Alif',
        ),
        HalfLetterCardItem(
          id: 'r6_ta_alif',
          arabic: 'تا',
          hindiHint: 'ता अलिफ़',
          englishHint: 'Ta-Alif',
        ),
      ],
    ),

    // Row 7 (RTL: right to left)
    HalfLetterRow(
      id: 'row_7',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r7_tha_alif',
          arabic: 'ثا',
          hindiHint: 'सा अलिफ़',
          englishHint: 'Tha-Alif',
        ),
        HalfLetterCardItem(
          id: 'r7_noon_alif',
          arabic: 'نا',
          hindiHint: 'नून अलिफ़',
          englishHint: 'Noon-Alif',
        ),
        HalfLetterCardItem(
          id: 'r7_ya_alif',
          arabic: 'يا',
          hindiHint: 'या अलिफ़',
          englishHint: 'Ya-Alif',
        ),
        HalfLetterCardItem(
          id: 'r7_ba_seen',
          arabic: 'بس',
          hindiHint: 'बा सीन',
          englishHint: 'Ba-Seen',
        ),
        HalfLetterCardItem(
          id: 'r7_tha_ha',
          arabic: 'ثح',
          hindiHint: 'सा हा',
          englishHint: 'Tha-Ha',
        ),
      ],
    ),

    // Row 8 (RTL: right to left)
    HalfLetterRow(
      id: 'row_8',
      cards: <HalfLetterCardItem>[
        HalfLetterCardItem(
          id: 'r8_tha_seen',
          arabic: 'ثس',
          hindiHint: 'सा सीन',
          englishHint: 'Tha-Seen',
        ),
      ],
    ),
  ];
}
