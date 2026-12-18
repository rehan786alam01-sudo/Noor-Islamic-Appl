enum TanweenPairType {
  tanween,
  nooneSakin,
}

enum TanweenVowelKind {
  fathatan,
  kasratan,
  dammatan,
}

class TanweenPairCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final TanweenPairType pairType;
  final TanweenVowelKind vowelKind;

  const TanweenPairCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.pairType,
    required this.vowelKind,
  });
}

class TanweenPairRow {
  final String id;
  final List<TanweenPairCardItem> cards;

  const TanweenPairRow({
    required this.id,
    required this.cards,
  });
}

class TanweenWaNooneSakinData {
  static const String lessonTitleHindi = 'तनवीन वा नूने साकिन';
  static const String lessonTitleEnglish = 'Tanween and Noon Sakin';

  // दाएँ से बाएँ (RTL) क्रम में सभी 5 पंक्तियाँ
  static const List<TanweenPairRow> rows = <TanweenPairRow>[
    // Row 1 (RTL: right to left)
    TanweenPairRow(
      id: 'row_1',
      cards: <TanweenPairCardItem>[
        TanweenPairCardItem(
          id: 'r1_ta_fathatan',
          arabic: 'تًا',
          hindiReading: 'तन्',
          englishReading: 'Tan',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.fathatan,
        ),
        TanweenPairCardItem(
          id: 'r1_ta_fatha_noon_sakin',
          arabic: 'تَنْ',
          hindiReading: 'तन्',
          englishReading: 'Tan',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.fathatan,
        ),
        TanweenPairCardItem(
          id: 'r1_ta_kasratan',
          arabic: 'تٍ',
          hindiReading: 'तिन्',
          englishReading: 'Tin',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.kasratan,
        ),
        TanweenPairCardItem(
          id: 'r1_ta_kasra_noon_sakin',
          arabic: 'تِنْ',
          hindiReading: 'तिन्',
          englishReading: 'Tin',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.kasratan,
        ),
        TanweenPairCardItem(
          id: 'r1_ta_dammatan',
          arabic: 'تٌ',
          hindiReading: 'तुन्',
          englishReading: 'Tun',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.dammatan,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    TanweenPairRow(
      id: 'row_2',
      cards: <TanweenPairCardItem>[
        TanweenPairCardItem(
          id: 'r2_ta_damma_noon_sakin',
          arabic: 'تُنْ',
          hindiReading: 'तुन्',
          englishReading: 'Tun',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.dammatan,
        ),
        TanweenPairCardItem(
          id: 'r2_tha_fathatan',
          arabic: 'ثًا',
          hindiReading: 'सन्',
          englishReading: 'Than',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.fathatan,
        ),
        TanweenPairCardItem(
          id: 'r2_tha_fatha_noon_sakin',
          arabic: 'ثَنْ',
          hindiReading: 'सन्',
          englishReading: 'Than',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.fathatan,
        ),
        TanweenPairCardItem(
          id: 'r2_tha_kasratan',
          arabic: 'ثٍ',
          hindiReading: 'सिन्',
          englishReading: 'Thin',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.kasratan,
        ),
        TanweenPairCardItem(
          id: 'r2_tha_kasra_noon_sakin',
          arabic: 'ثِنْ',
          hindiReading: 'सिन्',
          englishReading: 'Thin',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.kasratan,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    TanweenPairRow(
      id: 'row_3',
      cards: <TanweenPairCardItem>[
        TanweenPairCardItem(
          id: 'r3_tha_dammatan',
          arabic: 'ثٌ',
          hindiReading: 'सुन्',
          englishReading: 'Thun',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.dammatan,
        ),
        TanweenPairCardItem(
          id: 'r3_tha_damma_noon_sakin',
          arabic: 'ثُنْ',
          hindiReading: 'सुन्',
          englishReading: 'Thun',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.dammatan,
        ),
        TanweenPairCardItem(
          id: 'r3_jeem_fathatan',
          arabic: 'جًا',
          hindiReading: 'जन्',
          englishReading: 'Jan',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.fathatan,
        ),
        TanweenPairCardItem(
          id: 'r3_jeem_fatha_noon_sakin',
          arabic: 'جَنْ',
          hindiReading: 'जन्',
          englishReading: 'Jan',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.fathatan,
        ),
        TanweenPairCardItem(
          id: 'r3_jeem_kasratan',
          arabic: 'جٍ',
          hindiReading: 'जिन्',
          englishReading: 'Jin',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.kasratan,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    TanweenPairRow(
      id: 'row_4',
      cards: <TanweenPairCardItem>[
        TanweenPairCardItem(
          id: 'r4_jeem_kasra_noon_sakin',
          arabic: 'جِنْ',
          hindiReading: 'जिन्',
          englishReading: 'Jin',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.kasratan,
        ),
        TanweenPairCardItem(
          id: 'r4_jeem_dammatan',
          arabic: 'جٌ',
          hindiReading: 'जुन्',
          englishReading: 'Jun',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.dammatan,
        ),
        TanweenPairCardItem(
          id: 'r4_jeem_damma_noon_sakin',
          arabic: 'جُنْ',
          hindiReading: 'जुन्',
          englishReading: 'Jun',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.dammatan,
        ),
        TanweenPairCardItem(
          id: 'r4_dal_fathatan',
          arabic: 'دًا',
          hindiReading: 'दन्',
          englishReading: 'Dan',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.fathatan,
        ),
        TanweenPairCardItem(
          id: 'r4_dal_fatha_noon_sakin',
          arabic: 'دَنْ',
          hindiReading: 'दन्',
          englishReading: 'Dan',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.fathatan,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    TanweenPairRow(
      id: 'row_5',
      cards: <TanweenPairCardItem>[
        TanweenPairCardItem(
          id: 'r5_dal_kasratan',
          arabic: 'دٍ',
          hindiReading: 'दिन्',
          englishReading: 'Din',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.kasratan,
        ),
        TanweenPairCardItem(
          id: 'r5_dal_kasra_noon_sakin',
          arabic: 'دِنْ',
          hindiReading: 'दिन्',
          englishReading: 'Din',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.kasratan,
        ),
        TanweenPairCardItem(
          id: 'r5_dal_dammatan',
          arabic: 'دٌ',
          hindiReading: 'दुन्',
          englishReading: 'Dun',
          pairType: TanweenPairType.tanween,
          vowelKind: TanweenVowelKind.dammatan,
        ),
        TanweenPairCardItem(
          id: 'r5_dal_damma_noon_sakin',
          arabic: 'دُنْ',
          hindiReading: 'दुन्',
          englishReading: 'Dun',
          pairType: TanweenPairType.nooneSakin,
          vowelKind: TanweenVowelKind.dammatan,
        ),
      ],
    ),
  ];
}
