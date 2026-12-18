class YaMaddaCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool isMustali;

  const YaMaddaCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.isMustali = false,
  });
}

class YaMaddaRow {
  final String id;
  final List<YaMaddaCardItem> cards;

  const YaMaddaRow({
    required this.id,
    required this.cards,
  });
}

class YaMaddaData {
  static const String lessonTitleHindi = 'या मद्दा';
  static const String lessonTitleEnglish = 'Ya Madda';

  static const String mustaliNoteHindi =
      'नीले रंग वाले हुरूफ़ हुरूफ़े मुस्तलिया हैं। इनको मोटी आवाज मे पढ़ा जाता है।';

  static const String mustaliNoteEnglish =
      'Blue-colored letters are Hurufe Mustali; pronounce them with a full/heavy sound.';

  // दाएँ से बाएँ (RTL) क्रम में पंक्तियाँ
  static const List<YaMaddaRow> rows = <YaMaddaRow>[
    // Row 1 (RTL: right to left)
    YaMaddaRow(
      id: 'row_1',
      cards: <YaMaddaCardItem>[
        YaMaddaCardItem(
          id: 'r1_hamza_ya',
          arabic: 'إِي',
          hindiReading: 'ई',
          englishReading: 'I',
        ),
        YaMaddaCardItem(
          id: 'r1_ba_ya',
          arabic: 'بِي',
          hindiReading: 'बी',
          englishReading: 'Bi',
        ),
        YaMaddaCardItem(
          id: 'r1_ta_ya',
          arabic: 'تِي',
          hindiReading: 'ती',
          englishReading: 'Ti',
        ),
        YaMaddaCardItem(
          id: 'r1_tha_ya',
          arabic: 'ثِي',
          hindiReading: 'सी',
          englishReading: 'Thi',
        ),
        YaMaddaCardItem(
          id: 'r1_jeem_ya',
          arabic: 'جِي',
          hindiReading: 'जी',
          englishReading: 'Ji',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    YaMaddaRow(
      id: 'row_2',
      cards: <YaMaddaCardItem>[
        YaMaddaCardItem(
          id: 'r2_ha_ya',
          arabic: 'حِي',
          hindiReading: 'ही',
          englishReading: 'Hi',
        ),
        YaMaddaCardItem(
          id: 'r2_kha_ya',
          arabic: 'خِي',
          hindiReading: 'ख़ी',
          englishReading: 'Khi',
          isMustali: true,
        ),
        YaMaddaCardItem(
          id: 'r2_dal_ya',
          arabic: 'دِي',
          hindiReading: 'दी',
          englishReading: 'Di',
        ),
        YaMaddaCardItem(
          id: 'r2_dhal_ya',
          arabic: 'ذِي',
          hindiReading: 'ज़ी',
          englishReading: 'Dhi',
        ),
        YaMaddaCardItem(
          id: 'r2_ra_ya',
          arabic: 'رِي',
          hindiReading: 'री',
          englishReading: 'Ri',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    YaMaddaRow(
      id: 'row_3',
      cards: <YaMaddaCardItem>[
        YaMaddaCardItem(
          id: 'r3_za_ya',
          arabic: 'زِي',
          hindiReading: 'ज़ी',
          englishReading: 'Zi',
        ),
        YaMaddaCardItem(
          id: 'r3_seen_ya',
          arabic: 'سِي',
          hindiReading: 'सी',
          englishReading: 'Si',
        ),
        YaMaddaCardItem(
          id: 'r3_sheen_ya',
          arabic: 'شِي',
          hindiReading: 'शी',
          englishReading: 'Shi',
        ),
        YaMaddaCardItem(
          id: 'r3_sad_ya',
          arabic: 'صِي',
          hindiReading: 'स्वादी',
          englishReading: 'Sadi',
          isMustali: true,
        ),
        YaMaddaCardItem(
          id: 'r3_dad_ya',
          arabic: 'ضِي',
          hindiReading: 'ज़्वादी',
          englishReading: 'Dadi',
          isMustali: true,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    YaMaddaRow(
      id: 'row_4',
      cards: <YaMaddaCardItem>[
        YaMaddaCardItem(
          id: 'r4_ta_ya',
          arabic: 'طِي',
          hindiReading: 'तोई',
          englishReading: 'Ti',
          isMustali: true,
        ),
        YaMaddaCardItem(
          id: 'r4_za_mustali_ya',
          arabic: 'ظِي',
          hindiReading: 'ज़ोई',
          englishReading: 'Zi',
          isMustali: true,
        ),
        YaMaddaCardItem(
          id: 'r4_ayn_ya',
          arabic: 'عِي',
          hindiReading: 'ई',
          englishReading: '\'I',
        ),
        YaMaddaCardItem(
          id: 'r4_ghayn_ya',
          arabic: 'غِي',
          hindiReading: 'ग़ईनी',
          englishReading: 'Ghayni',
          isMustali: true,
        ),
        YaMaddaCardItem(
          id: 'r4_fa_ya',
          arabic: 'فِي',
          hindiReading: 'फ़ी',
          englishReading: 'Fi',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    YaMaddaRow(
      id: 'row_5',
      cards: <YaMaddaCardItem>[
        YaMaddaCardItem(
          id: 'r5_qaf_ya',
          arabic: 'قِي',
          hindiReading: 'क़ाफ़ी',
          englishReading: 'Qafi',
          isMustali: true,
        ),
        YaMaddaCardItem(
          id: 'r5_kaf_ya',
          arabic: 'كِي',
          hindiReading: 'की',
          englishReading: 'Ki',
        ),
        YaMaddaCardItem(
          id: 'r5_lam_ya',
          arabic: 'لِي',
          hindiReading: 'ली',
          englishReading: 'Li',
        ),
        YaMaddaCardItem(
          id: 'r5_meem_ya',
          arabic: 'मِي',
          hindiReading: 'मी',
          englishReading: 'Mi',
        ),
        YaMaddaCardItem(
          id: 'r5_noon_ya',
          arabic: 'نِي',
          hindiReading: 'नी',
          englishReading: 'Ni',
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    YaMaddaRow(
      id: 'row_6',
      cards: <YaMaddaCardItem>[
        YaMaddaCardItem(
          id: 'r6_waw_ya',
          arabic: 'وِي',
          hindiReading: 'वी',
          englishReading: 'Wi',
        ),
        YaMaddaCardItem(
          id: 'r6_ha_ya',
          arabic: 'هِي',
          hindiReading: 'ही',
          englishReading: 'Hi',
        ),
        YaMaddaCardItem(
          id: 'r6_ya_ya',
          arabic: 'يِي',
          hindiReading: 'यी',
          englishReading: 'Yi',
        ),
      ],
    ),
  ];
}
