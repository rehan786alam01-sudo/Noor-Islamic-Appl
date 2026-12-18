class YaLeenCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool isMustali;

  const YaLeenCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.isMustali = false,
  });
}

class YaLeenRow {
  final String id;
  final List<YaLeenCardItem> cards;

  const YaLeenRow({
    required this.id,
    required this.cards,
  });
}

class YaLeenData {
  static const String lessonTitleHindi = 'या लीन';
  static const String lessonTitleEnglish = 'Ya Leen';

  static const String mustaliNoteHindi =
      'नीले रंग वाले हुरूफ़ हुरूफ़े मुस्तलिया हैं। इनको मोटी आवाज मे पढ़ा जाता है।';

  static const String mustaliNoteEnglish =
      'Blue-colored letters are Hurufe Mustali; pronounce them with a full/heavy sound.';

  // दाएँ से बाएँ (RTL) क्रम में पंक्तियाँ
  static const List<YaLeenRow> rows = <YaLeenRow>[
    // Row 1 (RTL: right to left)
    YaLeenRow(
      id: 'row_1',
      cards: <YaLeenCardItem>[
        YaLeenCardItem(
          id: 'r1_alif_ya_leen',
          arabic: 'اَيْ',
          hindiReading: 'अइ',
          englishReading: 'Ai',
        ),
        YaLeenCardItem(
          id: 'r1_ba_ya_leen',
          arabic: 'بَيْ',
          hindiReading: 'बइ',
          englishReading: 'Bai',
        ),
        YaLeenCardItem(
          id: 'r1_ta_ya_leen',
          arabic: 'تَيْ',
          hindiReading: 'तइ',
          englishReading: 'Tai',
        ),
        YaLeenCardItem(
          id: 'r1_tha_ya_leen',
          arabic: 'ثَيْ',
          hindiReading: 'सइ',
          englishReading: 'Thai',
        ),
        YaLeenCardItem(
          id: 'r1_jeem_ya_leen',
          arabic: 'جَيْ',
          hindiReading: 'जइ',
          englishReading: 'Jai',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    YaLeenRow(
      id: 'row_2',
      cards: <YaLeenCardItem>[
        YaLeenCardItem(
          id: 'r2_ha_ya_leen',
          arabic: 'حَيْ',
          hindiReading: 'हइ',
          englishReading: 'Hai',
        ),
        YaLeenCardItem(
          id: 'r2_kha_ya_leen',
          arabic: 'خَيْ',
          hindiReading: 'ख़इ',
          englishReading: 'Khai',
          isMustali: true,
        ),
        YaLeenCardItem(
          id: 'r2_dal_ya_leen',
          arabic: 'دَيْ',
          hindiReading: 'दइ',
          englishReading: 'Dai',
        ),
        YaLeenCardItem(
          id: 'r2_dhal_ya_leen',
          arabic: 'ذَيْ',
          hindiReading: 'ज़इ',
          englishReading: 'Dhai',
        ),
        YaLeenCardItem(
          id: 'r2_ra_ya_leen',
          arabic: 'رَيْ',
          hindiReading: 'रइ',
          englishReading: 'Rai',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    YaLeenRow(
      id: 'row_3',
      cards: <YaLeenCardItem>[
        YaLeenCardItem(
          id: 'r3_za_ya_leen',
          arabic: 'زَيْ',
          hindiReading: 'ज़इ',
          englishReading: 'Zai',
        ),
        YaLeenCardItem(
          id: 'r3_seen_ya_leen',
          arabic: 'سَيْ',
          hindiReading: 'सइ',
          englishReading: 'Sai',
        ),
        YaLeenCardItem(
          id: 'r3_sheen_ya_leen',
          arabic: 'شَيْ',
          hindiReading: 'शइ',
          englishReading: 'Shai',
        ),
        YaLeenCardItem(
          id: 'r3_sad_ya_leen',
          arabic: 'صَيْ',
          hindiReading: 'स्वादइ',
          englishReading: 'Sadai',
          isMustali: true,
        ),
        YaLeenCardItem(
          id: 'r3_dad_ya_leen',
          arabic: 'ضَيْ',
          hindiReading: 'ज़्वादइ',
          englishReading: 'Dadai',
          isMustali: true,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    YaLeenRow(
      id: 'row_4',
      cards: <YaLeenCardItem>[
        YaLeenCardItem(
          id: 'r4_ta_ya_leen',
          arabic: 'طَيْ',
          hindiReading: 'तोइ',
          englishReading: 'Tai',
          isMustali: true,
        ),
        YaLeenCardItem(
          id: 'r4_za_mustali_ya_leen',
          arabic: 'ظَيْ',
          hindiReading: 'ज़ोइ',
          englishReading: 'Zai',
          isMustali: true,
        ),
        YaLeenCardItem(
          id: 'r4_ayn_ya_leen',
          arabic: 'عَيْ',
          hindiReading: 'अइ',
          englishReading: '\'Ai',
        ),
        YaLeenCardItem(
          id: 'r4_ghayn_ya_leen',
          arabic: 'غَيْ',
          hindiReading: 'ग़ैनइ',
          englishReading: 'Ghaynai',
          isMustali: true,
        ),
        YaLeenCardItem(
          id: 'r4_fa_ya_leen',
          arabic: 'فَيْ',
          hindiReading: 'फ़इ',
          englishReading: 'Fai',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    YaLeenRow(
      id: 'row_5',
      cards: <YaLeenCardItem>[
        YaLeenCardItem(
          id: 'r5_qaf_ya_leen',
          arabic: 'قَيْ',
          hindiReading: 'क़ाफ़इ',
          englishReading: 'Qafai',
          isMustali: true,
        ),
        YaLeenCardItem(
          id: 'r5_kaf_ya_leen',
          arabic: 'كَيْ',
          hindiReading: 'कइ',
          englishReading: 'Kai',
        ),
        YaLeenCardItem(
          id: 'r5_lam_ya_leen',
          arabic: 'لَيْ',
          hindiReading: 'लइ',
          englishReading: 'Lai',
        ),
        YaLeenCardItem(
          id: 'r5_meem_ya_leen',
          arabic: 'मَيْ',
          hindiReading: 'मइ',
          englishReading: 'Mai',
        ),
        YaLeenCardItem(
          id: 'r5_noon_ya_leen',
          arabic: 'نَيْ',
          hindiReading: 'नइ',
          englishReading: 'Nai',
        ),
      ],
    ),
  ];
}
