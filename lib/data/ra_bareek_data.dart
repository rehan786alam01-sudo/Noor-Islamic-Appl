class RaBareekCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool isBareek;

  const RaBareekCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.isBareek = true,
  });
}

class RaBareekRow {
  final String id;
  final List<RaBareekCardItem> cards;

  const RaBareekRow({
    required this.id,
    required this.cards,
  });
}

class RaBareekData {
  static const String lessonTitleHindi = 'रा बारीक (हल्की आवाज़)';
  static const String lessonTitleEnglish = 'Ra Bareek (Light / Thin Sound)';

  static const String ruleNoteHindi = 'इस सबक मे रा को बारीक करके पढ़ना चाहिए';
  static const String ruleNoteEnglish =
      'In this lesson, Ra should be pronounced light (Bareek).';

  // स्क्रीनशॉट (1000197412.jpg / पेज 87) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 5 पंक्तियाँ (कुल 9 कार्ड्स)
  static const List<RaBareekRow> rows = <RaBareekRow>[
    // Row 1 (RTL: right to left)
    RaBareekRow(
      id: 'row_1',
      cards: <RaBareekCardItem>[
        RaBareekCardItem(
          id: 'r1_umirtu',
          arabic: 'اُمِرْتُ',
          hindiReading: 'उमिरतु',
          englishReading: 'Umirtu',
        ),
        RaBareekCardItem(
          id: 'r1_munhamirun',
          arabic: 'مُنْهَمِرٌ',
          hindiReading: 'मुनह़मिरुन्',
          englishReading: 'Munhamirun',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    RaBareekRow(
      id: 'row_2',
      cards: <RaBareekCardItem>[
        RaBareekCardItem(
          id: 'r2_wasbir',
          arabic: 'وَاصْبِرْ',
          hindiReading: 'वसबिर',
          englishReading: 'Wasbir',
        ),
        RaBareekCardItem(
          id: 'r2_min_sharrin',
          arabic: 'مِنْ شَرٍّ',
          hindiReading: 'मिन् शररिन्',
          englishReading: 'Min Sharrin',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    RaBareekRow(
      id: 'row_3',
      cards: <RaBareekCardItem>[
        RaBareekCardItem(
          id: 'r3_birrin_1',
          arabic: 'بِرٍّ',
          hindiReading: 'बिररिन्',
          englishReading: 'Birrin',
        ),
        RaBareekCardItem(
          id: 'r3_birrin_2',
          arabic: 'بِرٍّ',
          hindiReading: 'बिररिन्',
          englishReading: 'Birrin',
        ),
        RaBareekCardItem(
          id: 'r3_durriyyun',
          arabic: 'دُرِّىٌّ',
          hindiReading: 'दुररिय्युन्',
          englishReading: 'Durriyyun',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    RaBareekRow(
      id: 'row_4',
      cards: <RaBareekCardItem>[
        RaBareekCardItem(
          id: 'r4_mustamirrun',
          arabic: 'مُسْتَمِرٌّ',
          hindiReading: 'मुस्तमिररुन्',
          englishReading: 'Mustamirrun',
        ),
        RaBareekCardItem(
          id: 'r4_dhurriyyatan',
          arabic: 'ذُرِّيَّةً',
          hindiReading: 'ज़ुररिय्यतन',
          englishReading: 'Dhurriyyatan',
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    RaBareekRow(
      id: 'row_5',
      cards: <RaBareekCardItem>[
        RaBareekCardItem(
          id: 'r5_tuharrimu',
          arabic: 'تُحَرِّمُ',
          hindiReading: 'तुह़ररिमु',
          englishReading: 'Tuharrimu',
        ),
      ],
    ),
  ];
}
