class AlifMaddaCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool isMustali;

  const AlifMaddaCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.isMustali = false,
  });
}

class AlifMaddaRow {
  final String id;
  final List<AlifMaddaCardItem> cards;

  const AlifMaddaRow({
    required this.id,
    required this.cards,
  });
}

class AlifMaddaData {
  static const String lessonTitleHindi = 'अलिफ़ मद्दा';
  static const String lessonTitleEnglish = 'Alif Madda';

  static const String mustaliNoteHindi =
      'नीले रंग वाले हुरूफ़ हुरूफ़े मुस्तलिया हैं। इनको मोटी आवाज मे पढ़ा जाता है।';

  static const String mustaliNoteEnglish =
      'Blue-colored letters are Hurufe Mustali; pronounce them with a full/heavy sound.';

  // दाएँ से बाएँ (RTL) क्रम में सभी 6 पंक्तियाँ (कुल 28 हर्फ़)
  static const List<AlifMaddaRow> rows = <AlifMaddaRow>[
    // Row 1 (RTL: right to left)
    AlifMaddaRow(
      id: 'row_1',
      cards: <AlifMaddaCardItem>[
        AlifMaddaCardItem(
          id: 'r1_hamza_alif',
          arabic: 'ءَا',
          hindiReading: 'आ',
          englishReading: 'A',
        ),
        AlifMaddaCardItem(
          id: 'r1_ba_alif',
          arabic: 'بَا',
          hindiReading: 'बा',
          englishReading: 'Ba',
        ),
        AlifMaddaCardItem(
          id: 'r1_ta_alif',
          arabic: 'تَا',
          hindiReading: 'ता',
          englishReading: 'Ta',
        ),
        AlifMaddaCardItem(
          id: 'r1_tha_alif',
          arabic: 'ثَا',
          hindiReading: 'सा',
          englishReading: 'Tha',
        ),
        AlifMaddaCardItem(
          id: 'r1_jeem_alif',
          arabic: 'جَا',
          hindiReading: 'जा',
          englishReading: 'Ja',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    AlifMaddaRow(
      id: 'row_2',
      cards: <AlifMaddaCardItem>[
        AlifMaddaCardItem(
          id: 'r2_ha_alif',
          arabic: 'حَا',
          hindiReading: 'हा',
          englishReading: 'Ha',
        ),
        AlifMaddaCardItem(
          id: 'r2_kha_alif',
          arabic: 'خَا',
          hindiReading: 'ख़ा',
          englishReading: 'Kha',
          isMustali: true,
        ),
        AlifMaddaCardItem(
          id: 'r2_dal_alif',
          arabic: 'دَا',
          hindiReading: 'दा',
          englishReading: 'Da',
        ),
        AlifMaddaCardItem(
          id: 'r2_dhal_alif',
          arabic: 'ذَا',
          hindiReading: 'ज़ा',
          englishReading: 'Dha',
        ),
        AlifMaddaCardItem(
          id: 'r2_ra_alif',
          arabic: 'رَا',
          hindiReading: 'रा',
          englishReading: 'Ra',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    AlifMaddaRow(
      id: 'row_3',
      cards: <AlifMaddaCardItem>[
        AlifMaddaCardItem(
          id: 'r3_za_alif',
          arabic: 'زَا',
          hindiReading: 'ज़ा',
          englishReading: 'Za',
        ),
        AlifMaddaCardItem(
          id: 'r3_seen_alif',
          arabic: 'سَا',
          hindiReading: 'सा',
          englishReading: 'Sa',
        ),
        AlifMaddaCardItem(
          id: 'r3_sheen_alif',
          arabic: 'شَا',
          hindiReading: 'शा',
          englishReading: 'Sha',
        ),
        AlifMaddaCardItem(
          id: 'r3_sad_alif',
          arabic: 'صَا',
          hindiReading: 'स्वाद',
          englishReading: 'Sad',
          isMustali: true,
        ),
        AlifMaddaCardItem(
          id: 'r3_dad_alif',
          arabic: 'ضَا',
          hindiReading: 'ज़्वाद',
          englishReading: 'Dad',
          isMustali: true,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    AlifMaddaRow(
      id: 'row_4',
      cards: <AlifMaddaCardItem>[
        AlifMaddaCardItem(
          id: 'r4_ta_alif',
          arabic: 'طَا',
          hindiReading: 'तोआ',
          englishReading: 'Ta',
          isMustali: true,
        ),
        AlifMaddaCardItem(
          id: 'r4_za_mustali_alif',
          arabic: 'ظَا',
          hindiReading: 'ज़ोआ',
          englishReading: 'Za',
          isMustali: true,
        ),
        AlifMaddaCardItem(
          id: 'r4_ayn_alif',
          arabic: 'عَا',
          hindiReading: 'आ',
          englishReading: '\'A',
        ),
        AlifMaddaCardItem(
          id: 'r4_ghayn_alif',
          arabic: 'غَا',
          hindiReading: 'ग़ैन',
          englishReading: 'Ghayn',
          isMustali: true,
        ),
        AlifMaddaCardItem(
          id: 'r4_fa_alif',
          arabic: 'فَا',
          hindiReading: 'फ़ा',
          englishReading: 'Fa',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    AlifMaddaRow(
      id: 'row_5',
      cards: <AlifMaddaCardItem>[
        AlifMaddaCardItem(
          id: 'r5_qaf_alif',
          arabic: 'قَا',
          hindiReading: 'क़ाफ़',
          englishReading: 'Qaf',
          isMustali: true,
        ),
        AlifMaddaCardItem(
          id: 'r5_kaf_alif',
          arabic: 'كَا',
          hindiReading: 'काफ़',
          englishReading: 'Kaf',
        ),
        AlifMaddaCardItem(
          id: 'r5_lam_alif',
          arabic: 'لَا',
          hindiReading: 'ला',
          englishReading: 'La',
        ),
        AlifMaddaCardItem(
          id: 'r5_meem_alif',
          arabic: 'مَا',
          hindiReading: 'मा',
          englishReading: 'Ma',
        ),
        AlifMaddaCardItem(
          id: 'r5_noon_alif',
          arabic: 'نَا',
          hindiReading: 'ना',
          englishReading: 'Na',
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    AlifMaddaRow(
      id: 'row_6',
      cards: <AlifMaddaCardItem>[
        AlifMaddaCardItem(
          id: 'r6_waw_alif',
          arabic: 'وَا',
          hindiReading: 'वा',
          englishReading: 'Wa',
        ),
        AlifMaddaCardItem(
          id: 'r6_ha_alif',
          arabic: 'هَا',
          hindiReading: 'हा',
          englishReading: 'Ha',
        ),
        AlifMaddaCardItem(
          id: 'r6_ya_alif',
          arabic: 'يَا',
          hindiReading: 'या',
          englishReading: 'Ya',
        ),
      ],
    ),
  ];
}
