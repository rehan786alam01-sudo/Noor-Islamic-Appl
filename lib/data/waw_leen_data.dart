class WawLeenCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool isMustali;

  const WawLeenCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.isMustali = false,
  });
}

class WawLeenRow {
  final String id;
  final List<WawLeenCardItem> cards;

  const WawLeenRow({
    required this.id,
    required this.cards,
  });
}

class WawLeenData {
  static const String lessonTitleHindi = 'वाव लीन';
  static const String lessonTitleEnglish = 'Waw Leen';

  static const String mustaliNoteHindi =
      'नीले रंग वाले हुरूफ़ हुरूफ़े मुस्तलिया हैं। इनको मोटी आवाज मे पढ़ा जाता है।';

  static const String mustaliNoteEnglish =
      'Blue-colored letters are Hurufe Mustali; pronounce them with a full/heavy sound.';

  // दाएँ से बाएँ (RTL) क्रम में पंक्तियाँ
  static const List<WawLeenRow> rows = <WawLeenRow>[
    // Row 1 (RTL: right to left)
    WawLeenRow(
      id: 'row_1',
      cards: <WawLeenCardItem>[
        WawLeenCardItem(
          id: 'r1_alif_waw_leen',
          arabic: 'اَوْ',
          hindiReading: 'अउ',
          englishReading: 'Aw',
        ),
        WawLeenCardItem(
          id: 'r1_ba_waw_leen',
          arabic: 'بَوْ',
          hindiReading: 'बउ',
          englishReading: 'Baw',
        ),
        WawLeenCardItem(
          id: 'r1_ta_waw_leen',
          arabic: 'تَوْ',
          hindiReading: 'तउ',
          englishReading: 'Taw',
        ),
        WawLeenCardItem(
          id: 'r1_tha_waw_leen',
          arabic: 'ثَوْ',
          hindiReading: 'सउ',
          englishReading: 'Thaw',
        ),
        WawLeenCardItem(
          id: 'r1_jeem_waw_leen',
          arabic: 'جَوْ',
          hindiReading: 'जउ',
          englishReading: 'Jaw',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    WawLeenRow(
      id: 'row_2',
      cards: <WawLeenCardItem>[
        WawLeenCardItem(
          id: 'r2_ha_waw_leen',
          arabic: 'حَوْ',
          hindiReading: 'हउ',
          englishReading: 'Haw',
        ),
        WawLeenCardItem(
          id: 'r2_kha_waw_leen',
          arabic: 'خَوْ',
          hindiReading: 'ख़उ',
          englishReading: 'Khaw',
          isMustali: true,
        ),
        WawLeenCardItem(
          id: 'r2_dal_waw_leen',
          arabic: 'دَوْ',
          hindiReading: 'दउ',
          englishReading: 'Daw',
        ),
        WawLeenCardItem(
          id: 'r2_dhal_waw_leen',
          arabic: 'ذَوْ',
          hindiReading: 'ज़उ',
          englishReading: 'Dhaw',
        ),
        WawLeenCardItem(
          id: 'r2_ra_waw_leen',
          arabic: 'رَوْ',
          hindiReading: 'रउ',
          englishReading: 'Raw',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    WawLeenRow(
      id: 'row_3',
      cards: <WawLeenCardItem>[
        WawLeenCardItem(
          id: 'r3_za_waw_leen',
          arabic: 'زَوْ',
          hindiReading: 'ज़उ',
          englishReading: 'Zaw',
        ),
        WawLeenCardItem(
          id: 'r3_seen_waw_leen',
          arabic: 'سَوْ',
          hindiReading: 'सउ',
          englishReading: 'Saw',
        ),
        WawLeenCardItem(
          id: 'r3_sheen_waw_leen',
          arabic: 'شَوْ',
          hindiReading: 'शउ',
          englishReading: 'Shaw',
        ),
        WawLeenCardItem(
          id: 'r3_sad_waw_leen',
          arabic: 'صَوْ',
          hindiReading: 'स्वादउ',
          englishReading: 'Sadaw',
          isMustali: true,
        ),
        WawLeenCardItem(
          id: 'r3_dad_waw_leen',
          arabic: 'ضَوْ',
          hindiReading: 'ज़्वादउ',
          englishReading: 'Dadaw',
          isMustali: true,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    WawLeenRow(
      id: 'row_4',
      cards: <WawLeenCardItem>[
        WawLeenCardItem(
          id: 'r4_ta_waw_leen',
          arabic: 'طَوْ',
          hindiReading: 'तोउ',
          englishReading: 'Taw',
          isMustali: true,
        ),
        WawLeenCardItem(
          id: 'r4_za_mustali_waw_leen',
          arabic: 'ظَوْ',
          hindiReading: 'ज़ोउ',
          englishReading: 'Zaw',
          isMustali: true,
        ),
        WawLeenCardItem(
          id: 'r4_ain_waw_leen',
          arabic: 'عَوْ',
          hindiReading: 'अउ',
          englishReading: 'A\'w',
        ),
        WawLeenCardItem(
          id: 'r4_ghain_waw_leen',
          arabic: 'غَوْ',
          hindiReading: 'ग़उ',
          englishReading: 'Ghaw',
          isMustali: true,
        ),
        WawLeenCardItem(
          id: 'r4_fa_waw_leen',
          arabic: 'فَوْ',
          hindiReading: 'फ़उ',
          englishReading: 'Faw',
        ),
      ],
    ),
  ];
}
