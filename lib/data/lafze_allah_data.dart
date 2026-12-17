enum LafzeAllahVowelRule {
  zabar,
  pesh,
  zer,
}

class LafzeAllahExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final LafzeAllahVowelRule vowelRule;
  final bool isPur;

  const LafzeAllahExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.vowelRule,
    required this.isPur,
  });
}

class LafzeAllahSection {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String pronunciationTypeHindi;
  final String pronunciationTypeEnglish;
  final String ruleNoteHindi;
  final String ruleNoteEnglish;
  final LafzeAllahVowelRule vowelRule;
  final bool isPur;
  final List<LafzeAllahExampleItem> items;

  const LafzeAllahSection({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.pronunciationTypeHindi,
    required this.pronunciationTypeEnglish,
    required this.ruleNoteHindi,
    required this.ruleNoteEnglish,
    required this.vowelRule,
    required this.isPur,
    required this.items,
  });
}

class LafzeAllahData {
  static const String lessonTitleHindi = 'लफ़्ज़े अल्लाह का कायदा';
  static const String lessonTitleEnglish = 'Rule of Lafze Allah (اللّٰه)';
  static const String pageNumberLabel = '91';

  // स्क्रीनशॉट (1797531304258.jpeg / पेज 91) के अनुसार ज़बर, पेश और ज़ेर के उदाहरण
  static const List<LafzeAllahSection> sections = <LafzeAllahSection>[
    LafzeAllahSection(
      id: 'zabar_pur',
      titleHindi: 'ज़बर',
      titleEnglish: 'Zabar (Fatha)',
      pronunciationTypeHindi: 'पुर (मोटी आवाज़)',
      pronunciationTypeEnglish: 'Pur (Heavy / Full Sound)',
      ruleNoteHindi:
          'लफ़्ज़े अल्लाह (اللّٰه) से पहले वाले हर्फ़ पर ज़बर हो तो लफ़्ज़े अल्लाह को पुर (मोटी आवाज़) पढ़ा जाता है।',
      ruleNoteEnglish:
          'When the letter before Lafze Allah has Zabar, pronounce Lafze Allah heavy (Pur).',
      vowelRule: LafzeAllahVowelRule.zabar,
      isPur: true,
      items: <LafzeAllahExampleItem>[
        // Row 1 (RTL: right to left)
        LafzeAllahExampleItem(
          id: 'z_r1_innallaha',
          arabic: 'اِنَّ اللّٰهَ',
          hindiReading: 'इन्नल्लाहा',
          englishReading: 'Innallaha',
          vowelRule: LafzeAllahVowelRule.zabar,
          isPur: true,
        ),
        LafzeAllahExampleItem(
          id: 'z_r1_qalallahu',
          arabic: 'قَالَ اللّٰهُ',
          hindiReading: 'क़ालल्लाहु',
          englishReading: 'Qalallahu',
          vowelRule: LafzeAllahVowelRule.zabar,
          isPur: true,
        ),

        // Row 2 (RTL: right to left)
        LafzeAllahExampleItem(
          id: 'z_r2_samiallahu',
          arabic: 'سَمِعَ اللّٰهُ',
          hindiReading: 'समिअल्लाहु',
          englishReading: 'Sami\'allahu',
          vowelRule: LafzeAllahVowelRule.zabar,
          isPur: true,
        ),
      ],
    ),

    LafzeAllahSection(
      id: 'pesh_pur',
      titleHindi: 'पेश',
      titleEnglish: 'Pesh (Damma)',
      pronunciationTypeHindi: 'पुर (मोटी आवाज़)',
      pronunciationTypeEnglish: 'Pur (Heavy / Full Sound)',
      ruleNoteHindi:
          'लफ़्ज़े अल्लाह (اللّٰه) से पहले वाले हर्फ़ पर पेश हो तो लफ़्ज़े अल्लाह को पुर (मोटी आवाज़) पढ़ा जाता है।',
      ruleNoteEnglish:
          'When the letter before Lafze Allah has Pesh, pronounce Lafze Allah heavy (Pur).',
      vowelRule: LafzeAllahVowelRule.pesh,
      isPur: true,
      items: <LafzeAllahExampleItem>[
        // Row 1 (RTL: right to left)
        LafzeAllahExampleItem(
          id: 'p_r1_hududullahi',
          arabic: 'حُدُودُ اللّٰهِ',
          hindiReading: 'ह़ुदूदुल्लाहि',
          englishReading: 'Hududullahi',
          vowelRule: LafzeAllahVowelRule.pesh,
          isPur: true,
        ),
        LafzeAllahExampleItem(
          id: 'p_r1_yuridullahu',
          arabic: 'يُرِيدُ اللّٰهُ',
          hindiReading: 'युरीदुल्लाहु',
          englishReading: 'Yuridullahu',
          vowelRule: LafzeAllahVowelRule.pesh,
          isPur: true,
        ),

        // Row 2 (RTL: right to left)
        LafzeAllahExampleItem(
          id: 'p_r2_khalquullahi',
          arabic: 'خَلْقُ اللّٰهِ',
          hindiReading: 'ख़लक़ुल्लाहि',
          englishReading: 'Khalqullahi',
          vowelRule: LafzeAllahVowelRule.pesh,
          isPur: true,
        ),
      ],
    ),

    LafzeAllahSection(
      id: 'zer_bareek',
      titleHindi: 'ज़ेर',
      titleEnglish: 'Zer (Kasra)',
      pronunciationTypeHindi: 'बारीक (पतली आवाज़)',
      pronunciationTypeEnglish: 'Bareek (Light / Thin Sound)',
      ruleNoteHindi:
          'लफ़्ज़े अल्लाह (اللّٰه) से पहले वाले हर्फ़ के नीचे ज़ेर हो तो लफ़्ज़े अल्लाह को बारीक (पतली आवाज़) पढ़ा जाता है।',
      ruleNoteEnglish:
          'When the letter before Lafze Allah has Zer, pronounce Lafze Allah light (Bareek).',
      vowelRule: LafzeAllahVowelRule.zer,
      isPur: false,
      items: <LafzeAllahExampleItem>[
        // Row 1 (RTL: right to left)
        LafzeAllahExampleItem(
          id: 'zr_r1_balillahu',
          arabic: 'بَلِ اللّٰهُ',
          hindiReading: 'बलिल्लाहु',
          englishReading: 'Balillahu',
          vowelRule: LafzeAllahVowelRule.zer,
          isPur: false,
        ),
        LafzeAllahExampleItem(
          id: 'zr_r1_dinullahi',
          arabic: 'دِينُ اللّٰهِ',
          hindiReading: 'दीनुल्लाहि',
          englishReading: 'Dinullahi',
          vowelRule: LafzeAllahVowelRule.zer,
          isPur: false,
        ),

        // Row 2 (RTL: right to left)
        LafzeAllahExampleItem(
          id: 'zr_r2_amrullahi',
          arabic: 'اَمْرِ اللّٰهِ',
          hindiReading: 'अम्रिल्लाहि',
          englishReading: 'Amrullahi',
          vowelRule: LafzeAllahVowelRule.zer,
          isPur: false,
        ),
      ],
    ),
  ];
}
