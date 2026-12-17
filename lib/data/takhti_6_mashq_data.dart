enum Takhti6ItemKind {
  harakat,
  madda,
  leen,
  word,
  separator,
}

class Takhti6MashqItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final Takhti6ItemKind kind;

  const Takhti6MashqItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.kind,
  });

  bool get isSeparator => kind == Takhti6ItemKind.separator;
}

class Takhti6MashqLine {
  final String id;
  final List<Takhti6MashqItem> items;

  const Takhti6MashqLine({
    required this.id,
    required this.items,
  });
}

class Takhti6MashqData {
  static const String takhtiTitleHindi = '6 तख़्ती नम्बर';
  static const String takhtiTitleEnglish = 'Takhti Number 6';

  static const String subTitleHindi = 'मस्क हराकात, हुरूफ़े मद्दह, हुरूफ़े लीन';
  static const String subTitleEnglish = 'Practice of Harakat, Hurufe Maddah, Hurufe Leen';

  // दाएँ से बाएँ (RTL) क्रम में सभी 6 पंक्तियाँ
  static const List<Takhti6MashqLine> lines = <Takhti6MashqLine>[
    // Line 1 (RTL: right to left)
    Takhti6MashqLine(
      id: 'line_1',
      items: <Takhti6MashqItem>[
        Takhti6MashqItem(
          id: 'l1_ba_zabar',
          arabic: 'بَ',
          hindiReading: 'बा',
          englishReading: 'Ba',
          kind: Takhti6ItemKind.harakat,
        ),
        Takhti6MashqItem(
          id: 'l1_ba_zer_1',
          arabic: 'بِ',
          hindiReading: 'बि',
          englishReading: 'Bi',
          kind: Takhti6ItemKind.harakat,
        ),
        Takhti6MashqItem(
          id: 'l1_ba_alif_madda',
          arabic: 'بَا',
          hindiReading: 'बा',
          englishReading: 'Ba',
          kind: Takhti6ItemKind.madda,
        ),
        Takhti6MashqItem(
          id: 'l1_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6ItemKind.separator,
        ),
        Takhti6MashqItem(
          id: 'l1_ba_zer_2',
          arabic: 'بِ',
          hindiReading: 'बि',
          englishReading: 'Bi',
          kind: Takhti6ItemKind.harakat,
        ),
        Takhti6MashqItem(
          id: 'l1_ba_zer_3',
          arabic: 'بِ',
          hindiReading: 'बि',
          englishReading: 'Bi',
          kind: Takhti6ItemKind.harakat,
        ),
        Takhti6MashqItem(
          id: 'l1_ba_ya_madda',
          arabic: 'بِي',
          hindiReading: 'बी',
          englishReading: 'Bi',
          kind: Takhti6ItemKind.madda,
        ),
        Takhti6MashqItem(
          id: 'l1_ba_ya_leen',
          arabic: 'بَيْ',
          hindiReading: 'बइ',
          englishReading: 'Bai',
          kind: Takhti6ItemKind.leen,
        ),
      ],
    ),

    // Line 2 (RTL: right to left)
    Takhti6MashqLine(
      id: 'line_2',
      items: <Takhti6MashqItem>[
        Takhti6MashqItem(
          id: 'l2_ba_pesh_1',
          arabic: 'بُ',
          hindiReading: 'बु',
          englishReading: 'Bu',
          kind: Takhti6ItemKind.harakat,
        ),
        Takhti6MashqItem(
          id: 'l2_ba_pesh_2',
          arabic: 'بُ',
          hindiReading: 'बु',
          englishReading: 'Bu',
          kind: Takhti6ItemKind.harakat,
        ),
        Takhti6MashqItem(
          id: 'l2_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6ItemKind.separator,
        ),
        Takhti6MashqItem(
          id: 'l2_ba_waw_madda',
          arabic: 'بُو',
          hindiReading: 'बू',
          englishReading: 'Bu',
          kind: Takhti6ItemKind.madda,
        ),
        Takhti6MashqItem(
          id: 'l2_ba_waw_leen',
          arabic: 'بَوْ',
          hindiReading: 'बउ',
          englishReading: 'Baw',
          kind: Takhti6ItemKind.leen,
        ),
      ],
    ),

    // Line 3 (RTL: right to left)
    Takhti6MashqLine(
      id: 'line_3',
      items: <Takhti6MashqItem>[
        Takhti6MashqItem(
          id: 'l3_jeem_waw_madda',
          arabic: 'جُو',
          hindiReading: 'जू',
          englishReading: 'Ju',
          kind: Takhti6ItemKind.madda,
        ),
        Takhti6MashqItem(
          id: 'l3_jeem_waw_leen',
          arabic: 'جَوْ',
          hindiReading: 'जउ',
          englishReading: 'Jaw',
          kind: Takhti6ItemKind.leen,
        ),
        Takhti6MashqItem(
          id: 'l3_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6ItemKind.separator,
        ),
        Takhti6MashqItem(
          id: 'l3_jeem_ya_madda',
          arabic: 'جِي',
          hindiReading: 'जी',
          englishReading: 'Ji',
          kind: Takhti6ItemKind.madda,
        ),
        Takhti6MashqItem(
          id: 'l3_jeem_zer',
          arabic: 'جِ',
          hindiReading: 'जि',
          englishReading: 'Ji',
          kind: Takhti6ItemKind.harakat,
        ),
        Takhti6MashqItem(
          id: 'l3_jeem_ya_leen',
          arabic: 'جَيْ',
          hindiReading: 'जइ',
          englishReading: 'Jai',
          kind: Takhti6ItemKind.leen,
        ),
      ],
    ),

    // Line 4 (RTL: right to left)
    Takhti6MashqLine(
      id: 'line_4',
      items: <Takhti6MashqItem>[
        Takhti6MashqItem(
          id: 'l4_khalaqa',
          arabic: 'خَلَقَ',
          hindiReading: 'ख़लक़',
          englishReading: 'Khalaqa',
          kind: Takhti6ItemKind.word,
        ),
        Takhti6MashqItem(
          id: 'l4_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6ItemKind.separator,
        ),
        Takhti6MashqItem(
          id: 'l4_idha_waqaba',
          arabic: 'اِذَا وَقَبَ',
          hindiReading: 'इज़ा वक़बा',
          englishReading: 'Idha Waqaba',
          kind: Takhti6ItemKind.word,
        ),
      ],
    ),

    // Line 5 (RTL: right to left)
    Takhti6MashqLine(
      id: 'line_5',
      items: <Takhti6MashqItem>[
        Takhti6MashqItem(
          id: 'l5_wa_idha_quria',
          arabic: 'وَاِذَا قُرِئَ',
          hindiReading: 'वइज़ा क़ुरिअ',
          englishReading: 'Wa Idha Quri\'a',
          kind: Takhti6ItemKind.word,
        ),
        Takhti6MashqItem(
          id: 'l5_sep_1',
          arabic: '❖',
          hindiReading: '',
          englishReading: '',
          kind: Takhti6ItemKind.separator,
        ),
        Takhti6MashqItem(
          id: 'l5_wa_kawaiba',
          arabic: 'وَكَوَاعِبَ',
          hindiReading: 'वकवाइबा',
          englishReading: 'Wa Kawa\'iba',
          kind: Takhti6ItemKind.word,
        ),
      ],
    ),

    // Line 6 (RTL: right to left)
    Takhti6MashqLine(
      id: 'line_6',
      items: <Takhti6MashqItem>[
        Takhti6MashqItem(
          id: 'l6_fi_jidiha',
          arabic: 'فِى جِيدِهَا',
          hindiReading: 'फ़ी जीदिहा',
          englishReading: 'Fi Jidiha',
          kind: Takhti6ItemKind.word,
        ),
      ],
    ),
  ];
}
