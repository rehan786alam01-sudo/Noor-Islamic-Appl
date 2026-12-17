class Takhti21MuqattaatItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final List<String> componentLettersHindi;
  final String noteHindi;
  final String noteEnglish;

  const Takhti21MuqattaatItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.componentLettersHindi,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class Takhti21MuqattaatRow {
  final String id;
  final List<Takhti21MuqattaatItem> items;

  const Takhti21MuqattaatRow({
    required this.id,
    required this.items,
  });
}

class Takhti21HurufeMuqattaatData {
  static const String takhtiTitleHindi = '21 तख़्ती नम्बर';
  static const String takhtiTitleEnglish = 'Takhti Number 21';

  static const String subTitleHindi = 'हुरूफ़े मुक़त्ताआत';
  static const String subTitleEnglish = 'Hurufe Muqatta\'at (Disconnected Letters)';

  static const String pageNumberLabel = '99';

  static const String ruleSummaryHindi =
      'हुरूफ़े मुक़त्ताआत को इनके अक्षरों के नाम के अनुसार हिज्जे व मद के नियमों के साथ अलग-अलग पढ़ते हैं।';

  static const String ruleSummaryEnglish =
      'Hurufe Muqatta\'at are pronounced by their individual letter names observing proper Madd and tajwid rules.';

  // स्क्रीनशॉट (1797531945765.jpeg / पेज 99) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 4 पंक्तियाँ (कुल 14 कार्ड्स)
  static const List<Takhti21MuqattaatRow> rows = <Takhti21MuqattaatRow>[
    // Row 1 (RTL: right to left)
    Takhti21MuqattaatRow(
      id: 'row_1',
      items: <Takhti21MuqattaatItem>[
        Takhti21MuqattaatItem(
          id: 'r1_alif_lam_mim',
          arabic: 'الٓمّٓ',
          hindiReading: 'अलिफ़ लाम मीम',
          englishReading: 'Alif Lam Mim',
          componentLettersHindi: <String>['अलिफ़', 'लाम', 'मीम'],
          noteHindi: 'लाम और मीम पर मद व गुन्ना के नियमों का ध्यान रखें।',
          noteEnglish: 'Observe prolongation and ghunnah rules on Lam and Mim.',
        ),
        Takhti21MuqattaatItem(
          id: 'r1_alif_lam_mim_sad',
          arabic: 'الٓمّٓصٓ',
          hindiReading: 'अलिफ़ लाम मीम साद',
          englishReading: 'Alif Lam Mim Sad',
          componentLettersHindi: <String>['अलिफ़', 'लाम', 'मीम', 'साद'],
          noteHindi: 'साद को पुर (मोटी आवाज़) और क़लक़ला के साथ पढ़ेंगे।',
          noteEnglish: 'Sad is pronounced heavy (Pur) with qalqalah at the end.',
        ),
        Takhti21MuqattaatItem(
          id: 'r1_alif_lam_ra',
          arabic: 'الٓرٰ',
          hindiReading: 'अलिफ़ लाम रा',
          englishReading: 'Alif Lam Ra',
          componentLettersHindi: <String>['अलिफ़', 'लाम', 'रा'],
          noteHindi: 'रा को पुर (मोटी आवाज़) पढ़ेंगे।',
          noteEnglish: 'Ra is pronounced heavy (Pur).',
        ),
        Takhti21MuqattaatItem(
          id: 'r1_alif_lam_mim_ra',
          arabic: 'الٓمّٓرٰ',
          hindiReading: 'अलिफ़ लाम मीम रा',
          englishReading: 'Alif Lam Mim Ra',
          componentLettersHindi: <String>['अलिफ़', 'लाम', 'मीम', 'रा'],
          noteHindi: 'मीम के बाद मद और रा को पुर पढ़ेंगे।',
          noteEnglish: 'Prolong Mim and pronounce Ra heavy (Pur).',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    Takhti21MuqattaatRow(
      id: 'row_2',
      items: <Takhti21MuqattaatItem>[
        Takhti21MuqattaatItem(
          id: 'r2_kaf_ha_ya_ain_sad',
          arabic: 'كٰهٰيٰعٰصٓ',
          hindiReading: 'काफ़ ह़ा या ऐन साद',
          englishReading: 'Kaf Ha Ya \'Ain Sad',
          componentLettersHindi: <String>['काफ़', 'ह़ा', 'या', 'ऐन', 'साद'],
          noteHindi: 'पाँच हर्फ़ों का समूह — हर हर्फ़ के मद और मख़रज का ध्यान रखें।',
          noteEnglish: 'Five-letter combination; observe each letter\'s Madd and articulation.',
        ),
        Takhti21MuqattaatItem(
          id: 'r2_ta_ha',
          arabic: 'طٰهٰ',
          hindiReading: 'ता ह़ा',
          englishReading: 'Ta Ha',
          componentLettersHindi: <String>['ता', 'ह़ा'],
          noteHindi: 'ता को पुर और दोनों को दो हरकात के बराबर खींचकर पढ़ेंगे।',
          noteEnglish: 'Pronounce Ta heavy and prolong both letters for two counts.',
        ),
        Takhti21MuqattaatItem(
          id: 'r2_ta_sin_mim',
          arabic: 'طٰسّٓمّٓ',
          hindiReading: 'ता सीन मीम',
          englishReading: 'Ta Sin Mim',
          componentLettersHindi: <String>['ता', 'सीन', 'मीम'],
          noteHindi: 'सीन और मीम के मिलने पर गुन्ना व मद का ध्यान रखें।',
          noteEnglish: 'Observe ghunnah and prolongation where Sin meets Mim.',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    Takhti21MuqattaatRow(
      id: 'row_3',
      items: <Takhti21MuqattaatItem>[
        Takhti21MuqattaatItem(
          id: 'r3_ta_sin',
          arabic: 'طٰسٓ',
          hindiReading: 'ता सीन',
          englishReading: 'Ta Sin',
          componentLettersHindi: <String>['ता', 'सीन'],
          noteHindi: 'ता को पुर और सीन को मद के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce Ta heavy and prolong Sin.',
        ),
        Takhti21MuqattaatItem(
          id: 'r3_ya_sin',
          arabic: 'يٰسٓ',
          hindiReading: 'या सीन',
          englishReading: 'Ya Sin',
          componentLettersHindi: <String>['या', 'सीन'],
          noteHindi: 'या और सीन दोनों को मद के साथ साफ़ पढ़ेंगे।',
          noteEnglish: 'Pronounce both Ya and Sin clearly with prolongation.',
        ),
        Takhti21MuqattaatItem(
          id: 'r3_sad',
          arabic: 'صٓ',
          hindiReading: 'साद',
          englishReading: 'Sad',
          componentLettersHindi: <String>['साद'],
          noteHindi: 'साद को पुर और आख़िर में क़लक़ला के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce Sad heavy with qalqalah at the end.',
        ),
        Takhti21MuqattaatItem(
          id: 'r3_ha_mim',
          arabic: 'حٰمٓ',
          hindiReading: 'ह़ा मीम',
          englishReading: 'Ha Mim',
          componentLettersHindi: <String>['ह़ा', 'मीम'],
          noteHindi: 'ह़ा और मीम को मद के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce Ha and Mim with prolongation.',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    Takhti21MuqattaatRow(
      id: 'row_4',
      items: <Takhti21MuqattaatItem>[
        Takhti21MuqattaatItem(
          id: 'r4_ain_sin_qaf',
          arabic: 'عٰسٰقٓ',
          hindiReading: 'ऐन सीन क़ाफ़',
          englishReading: '\'Ain Sin Qaf',
          componentLettersHindi: <String>['ऐन', 'सीन', 'क़ाफ़'],
          noteHindi: 'ऐन और सीन के बीच इख़फ़ा व गुन्ना और क़ाफ़ को पुर पढ़ेंगे।',
          noteEnglish: 'Apply Ikhfa/ghunnah between \'Ain and Sin, and pronounce Qaf heavy.',
        ),
        Takhti21MuqattaatItem(
          id: 'r4_qaf',
          arabic: 'قٓ',
          hindiReading: 'क़ाफ़',
          englishReading: 'Qaf',
          componentLettersHindi: <String>['क़ाफ़'],
          noteHindi: 'क़ाफ़ को पुर और आख़िर में क़लक़ला के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce Qaf heavy with qalqalah at the end.',
        ),
        Takhti21MuqattaatItem(
          id: 'r4_nun',
          arabic: 'نٓ',
          hindiReading: 'नून',
          englishReading: 'Nun',
          componentLettersHindi: <String>['नून'],
          noteHindi: 'नून को मद के साथ पूरा पढ़ेंगे।',
          noteEnglish: 'Pronounce Nun in full with prolongation.',
        ),
      ],
    ),
  ];
}
