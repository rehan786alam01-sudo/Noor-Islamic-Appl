class RaPurCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool isPur;

  const RaPurCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.isPur = true,
  });
}

class RaPurRow {
  final String id;
  final List<RaPurCardItem> cards;

  const RaPurRow({
    required this.id,
    required this.cards,
  });
}

class RaPurData {
  static const String lessonTitleHindi = 'रा पुर (मोटी आवाज़)';
  static const String lessonTitleEnglish = 'Ra Pur (Heavy / Full Sound)';

  static const String ruleNoteHindi = 'इस सबक मे रा को पुर करके पढ़ना चाहिए';
  static const String ruleNoteEnglish =
      'In this lesson, Ra should be pronounced heavy (Pur).';

  // स्क्रीनशॉट (1000197410.jpg / पेज 86) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 7 पंक्तियाँ (कुल 13 कार्ड्स)
  static const List<RaPurRow> rows = <RaPurRow>[
    // Row 1 (RTL: right to left)
    RaPurRow(
      id: 'row_1',
      cards: <RaPurCardItem>[
        RaPurCardItem(
          id: 'r1_arsalna',
          arabic: 'اَرْسَلْنَا',
          hindiReading: 'अरसलना',
          englishReading: 'Arsalna',
        ),
        RaPurCardItem(
          id: 'r1_quranun',
          arabic: 'قُرْاٰنٌ',
          hindiReading: 'क़ुरआनुन्',
          englishReading: 'Qur\'anun',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    RaPurRow(
      id: 'row_2',
      cards: <RaPurCardItem>[
        RaPurCardItem(
          id: 'r2_yaghrurka',
          arabic: 'يَغْرُرْكَ',
          hindiReading: 'यग़रुरका',
          englishReading: 'Yaghrurka',
        ),
        RaPurCardItem(
          id: 'r2_mirsadan',
          arabic: 'مِرْصَادًا',
          hindiReading: 'मिरसादन्',
          englishReading: 'Mirsadan',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    RaPurRow(
      id: 'row_3',
      cards: <RaPurCardItem>[
        RaPurCardItem(
          id: 'r3_qirtasin',
          arabic: 'قِرْطَاسٍ',
          hindiReading: 'क़िरतासिन्',
          englishReading: 'Qirtasin',
        ),
        RaPurCardItem(
          id: 'r3_firqatun',
          arabic: 'فِرْقَةٌ',
          hindiReading: 'फ़िरक़तुन्',
          englishReading: 'Firqatun',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    RaPurRow(
      id: 'row_4',
      cards: <RaPurCardItem>[
        RaPurCardItem(
          id: 'r4_imara_tabu',
          arabic: 'اِمَارَتَا بُوْا',
          hindiReading: 'इमार ताबू',
          englishReading: 'Imarata Tabu',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    RaPurRow(
      id: 'row_5',
      cards: <RaPurCardItem>[
        RaPurCardItem(
          id: 'r5_rabbi_irjiuni',
          arabic: 'رَبِّ ارْجِعُونِ',
          hindiReading: 'रब्बिरजिऊनि',
          englishReading: 'Rabbi Irji\'uni',
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    RaPurRow(
      id: 'row_6',
      cards: <RaPurCardItem>[
        RaPurCardItem(
          id: 'r6_mustaqarrun',
          arabic: 'مُسْتَقَرٌّ',
          hindiReading: 'मुस्तक़ररुन्',
          englishReading: 'Mustaqarrun',
        ),
        RaPurCardItem(
          id: 'r6_fafirru',
          arabic: 'فَفِرُّوا',
          hindiReading: 'फ़फ़िररू',
          englishReading: 'Fafirru',
        ),
      ],
    ),

    // Row 7 (RTL: right to left)
    RaPurRow(
      id: 'row_7',
      cards: <RaPurCardItem>[
        RaPurCardItem(
          id: 'r7_barrin',
          arabic: 'بَرٍّ',
          hindiReading: 'बररिन्',
          englishReading: 'Barrin',
        ),
        RaPurCardItem(
          id: 'r7_barrun',
          arabic: 'بَرٌّ',
          hindiReading: 'बररुन्',
          englishReading: 'Barrun',
        ),
        RaPurCardItem(
          id: 'r7_marratan',
          arabic: 'مَرَّةً',
          hindiReading: 'मररतन',
          englishReading: 'Marratan',
        ),
      ],
    ),
  ];
}
