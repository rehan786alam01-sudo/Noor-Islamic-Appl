class WawMaddaCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool isMustali;

  const WawMaddaCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.isMustali = false,
  });
}

class WawMaddaRow {
  final String id;
  final List<WawMaddaCardItem> cards;

  const WawMaddaRow({
    required this.id,
    required this.cards,
  });
}

class WawMaddaData {
  static const String lessonTitleHindi = 'वाव मद्दा';
  static const String lessonTitleEnglish = 'Waw Madda';

  static const String mustaliNoteHindi =
      'नीले रंग वाले हुरूफ़ हुरूफ़े मुस्तलिया हैं। इनको मोटी आवाज मे पढ़ा जाता है।';

  static const String mustaliNoteEnglish =
      'Blue-colored letters are Hurufe Mustali; pronounce them with a full/heavy sound.';

  // दाएँ से बाएँ (RTL) क्रम में सभी 6 पंक्तियाँ (कुल 28 हर्फ़)
  static const List<WawMaddaRow> rows = <WawMaddaRow>[
    // Row 1 (RTL: right to left)
    WawMaddaRow(
      id: 'row_1',
      cards: <WawMaddaCardItem>[
        WawMaddaCardItem(
          id: 'r1_alif_waw',
          arabic: 'أُو',
          hindiReading: 'ऊ',
          englishReading: 'U',
        ),
        WawMaddaCardItem(
          id: 'r1_ba_waw',
          arabic: 'بُو',
          hindiReading: 'बू',
          englishReading: 'Bu',
        ),
        WawMaddaCardItem(
          id: 'r1_ta_waw',
          arabic: 'تُو',
          hindiReading: 'तू',
          englishReading: 'Tu',
        ),
        WawMaddaCardItem(
          id: 'r1_tha_waw',
          arabic: 'ثُو',
          hindiReading: 'सू',
          englishReading: 'Thu',
        ),
        WawMaddaCardItem(
          id: 'r1_jeem_waw',
          arabic: 'جُو',
          hindiReading: 'जू',
          englishReading: 'Ju',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    WawMaddaRow(
      id: 'row_2',
      cards: <WawMaddaCardItem>[
        WawMaddaCardItem(
          id: 'r2_ha_waw',
          arabic: 'حُو',
          hindiReading: 'हू',
          englishReading: 'Hu',
        ),
        WawMaddaCardItem(
          id: 'r2_kha_waw',
          arabic: 'خُو',
          hindiReading: 'ख़ू',
          englishReading: 'Khu',
          isMustali: true,
        ),
        WawMaddaCardItem(
          id: 'r2_dal_waw',
          arabic: 'دُو',
          hindiReading: 'दू',
          englishReading: 'Du',
        ),
        WawMaddaCardItem(
          id: 'r2_dhal_waw',
          arabic: 'ذُو',
          hindiReading: 'ज़ू',
          englishReading: 'Dhu',
        ),
        WawMaddaCardItem(
          id: 'r2_ra_waw',
          arabic: 'رُو',
          hindiReading: 'रू',
          englishReading: 'Ru',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    WawMaddaRow(
      id: 'row_3',
      cards: <WawMaddaCardItem>[
        WawMaddaCardItem(
          id: 'r3_za_waw',
          arabic: 'زُو',
          hindiReading: 'ज़ू',
          englishReading: 'Zu',
        ),
        WawMaddaCardItem(
          id: 'r3_seen_waw',
          arabic: 'سُو',
          hindiReading: 'सू',
          englishReading: 'Su',
        ),
        WawMaddaCardItem(
          id: 'r3_sheen_waw',
          arabic: 'شُو',
          hindiReading: 'शू',
          englishReading: 'Shu',
        ),
        WawMaddaCardItem(
          id: 'r3_sad_waw',
          arabic: 'صُو',
          hindiReading: 'स्वादू',
          englishReading: 'Sadu',
          isMustali: true,
        ),
        WawMaddaCardItem(
          id: 'r3_dad_waw',
          arabic: 'ضُو',
          hindiReading: 'ज़्वादू',
          englishReading: 'Dadu',
          isMustali: true,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    WawMaddaRow(
      id: 'row_4',
      cards: <WawMaddaCardItem>[
        WawMaddaCardItem(
          id: 'r4_ta_waw',
          arabic: 'طُو',
          hindiReading: 'तोऊ',
          englishReading: 'Tu',
          isMustali: true,
        ),
        WawMaddaCardItem(
          id: 'r4_za_mustali_waw',
          arabic: 'ظُو',
          hindiReading: 'ज़ोऊ',
          englishReading: 'Zu',
          isMustali: true,
        ),
        WawMaddaCardItem(
          id: 'r4_ayn_waw',
          arabic: 'عُو',
          hindiReading: 'ऊ',
          englishReading: '\'U',
        ),
        WawMaddaCardItem(
          id: 'r4_ghayn_waw',
          arabic: 'غُو',
          hindiReading: 'ग़ैनू',
          englishReading: 'Ghaynu',
          isMustali: true,
        ),
        WawMaddaCardItem(
          id: 'r4_fa_waw',
          arabic: 'فُو',
          hindiReading: 'फ़ू',
          englishReading: 'Fu',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    WawMaddaRow(
      id: 'row_5',
      cards: <WawMaddaCardItem>[
        WawMaddaCardItem(
          id: 'r5_qaf_waw',
          arabic: 'قُو',
          hindiReading: 'क़ाफ़ू',
          englishReading: 'Qafu',
          isMustali: true,
        ),
        WawMaddaCardItem(
          id: 'r5_kaf_waw',
          arabic: 'كُو',
          hindiReading: 'कू',
          englishReading: 'Ku',
        ),
        WawMaddaCardItem(
          id: 'r5_lam_waw',
          arabic: 'لُو',
          hindiReading: 'लू',
          englishReading: 'Lu',
        ),
        WawMaddaCardItem(
          id: 'r5_meem_waw',
          arabic: 'مُو',
          hindiReading: 'मू',
          englishReading: 'Mu',
        ),
        WawMaddaCardItem(
          id: 'r5_noon_waw',
          arabic: 'نُو',
          hindiReading: 'नू',
          englishReading: 'Nu',
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    WawMaddaRow(
      id: 'row_6',
      cards: <WawMaddaCardItem>[
        WawMaddaCardItem(
          id: 'r6_waw_waw',
          arabic: 'وُو',
          hindiReading: 'वू',
          englishReading: 'Wu',
        ),
        WawMaddaCardItem(
          id: 'r6_ha_waw',
          arabic: 'هُو',
          hindiReading: 'हू',
          englishReading: 'Hu',
        ),
        WawMaddaCardItem(
          id: 'r6_hamza_waw_end',
          arabic: 'ءُو',
          hindiReading: 'ऊ',
          englishReading: 'U',
        ),
        WawMaddaCardItem(
          id: 'r6_ya_waw',
          arabic: 'يُو',
          hindiReading: 'यू',
          englishReading: 'Yu',
        ),
      ],
    ),
  ];
}
