enum SafwiRuleType {
  ikhfaSafawi,
  idghamSafawi,
}

class SafwiExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String triggerLetterArabic;
  final SafwiRuleType ruleType;
  final String noteHindi;
  final String noteEnglish;

  const SafwiExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.triggerLetterArabic,
    required this.ruleType,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class SafwiSection {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String ruleNoteHindi;
  final String ruleNoteEnglish;
  final SafwiRuleType ruleType;
  final List<SafwiExampleItem> items;

  const SafwiSection({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.ruleNoteHindi,
    required this.ruleNoteEnglish,
    required this.ruleType,
    required this.items,
  });
}

class IkhfaIdghamSafwiData {
  static const String pageNumberLabel = '102';

  // स्क्रीनशॉट (1797532147559.jpeg / पेज 102) के अनुसार एख़फ़ाये सफ़वी और इदगामे सफ़वी के उदाहरण
  static const List<SafwiSection> sections = <SafwiSection>[
    SafwiSection(
      id: 'ikhfa_safawi',
      titleHindi: 'एख़फ़ाये सफ़वी',
      titleEnglish: 'Ikhfa Shafawi (Labial Hiding with Ghunnah)',
      ruleNoteHindi:
          'जब मीम साकिन (مْ) के बाद बा (ب) आए तो होठों से हल्का छिपाते हुए गुन्ना के साथ पढ़ा जाता है।',
      ruleNoteEnglish:
          'When Mim Sakin (مْ) is followed by Ba (ب), pronounce with nasal ghunnah while lightly hiding at the lips.',
      ruleType: SafwiRuleType.ikhfaSafawi,
      items: <SafwiExampleItem>[
        // Row 1 (RTL: right to left)
        SafwiExampleItem(
          id: 'is_r1_inna_rabbahum_bihim',
          arabic: 'اِنَّ رَبَّهُمْ بِهِمْ',
          hindiReading: 'इन्न रब्बह़ुम बिह़िम',
          englishReading: 'Inna Rabbahum Bihim',
          triggerLetterArabic: 'ب',
          ruleType: SafwiRuleType.ikhfaSafawi,
          noteHindi: 'رَبَّهُمْ के मीम साकिन के बाद بِهِمْ का बा (بِ) आया है, यहाँ गुन्ना के साथ एख़फ़ाये सफ़वी होगा।',
          noteEnglish: 'Mim Sakin in Rabbahum is followed by Ba (بِ) in Bihim; apply Ikhfa Shafawi with ghunnah.',
        ),
        SafwiExampleItem(
          id: 'is_r1_tarmihim_bihijaratin',
          arabic: 'تَرْمِيهِمْ بِحِجَارَةٍ',
          hindiReading: 'तरमीह़िम बिह़िजारतिन',
          englishReading: 'Tarmihim Bihijaratin',
          triggerLetterArabic: 'ب',
          ruleType: SafwiRuleType.ikhfaSafawi,
          noteHindi: 'تَرْمِيهِمْ के मीम साकिन के बाद بِحِجَارَةٍ का बा (بِ) आया है, यहाँ गुन्ना के साथ एख़फ़ाये सफ़वी होगा।',
          noteEnglish: 'Mim Sakin in Tarmihim is followed by Ba (بِ) in Bihijaratin; apply Ikhfa Shafawi with ghunnah.',
        ),

        // Row 2 (RTL: right to left)
        SafwiExampleItem(
          id: 'is_r2_wa_ma_hum_bimu_minina',
          arabic: 'وَمَا هُمْ بِمُؤْمِنِينَ',
          hindiReading: 'वमा ह़ुम बिमुअमिनीन',
          englishReading: 'Wa Ma Hum Bimu\'minina',
          triggerLetterArabic: 'ب',
          ruleType: SafwiRuleType.ikhfaSafawi,
          noteHindi: 'هُمْ के मीम साकिन के बाद بِمُؤْمِنِينَ का बा (بِ) आया है, यहाँ गुन्ना के साथ एख़फ़ाये सफ़वी होगा।',
          noteEnglish: 'Mim Sakin in Hum is followed by Ba (بِ) in Bimu\'minina; apply Ikhfa Shafawi with ghunnah.',
        ),
        SafwiExampleItem(
          id: 'is_r2_fabashshirhum_bi_adhabin',
          arabic: 'فَبَشِّرْهُمْ بِعَذَابٍ',
          hindiReading: 'फ़बशशिरह़ुम बिअज़ाबिन',
          englishReading: 'Fabashshirhum Bi\'adhabin',
          triggerLetterArabic: 'ب',
          ruleType: SafwiRuleType.ikhfaSafawi,
          noteHindi: 'فَبَشِّرْهُمْ के मीम साकिन के बाद بِعَذَابٍ का बा (بِ) आया है, यहाँ गुन्ना के साथ एख़फ़ाये सफ़वी होगा।',
          noteEnglish: 'Mim Sakin in Fabashshirhum is followed by Ba (بِ) in Bi\'adhabin; apply Ikhfa Shafawi with ghunnah.',
        ),
      ],
    ),

    SafwiSection(
      id: 'idgham_safawi',
      titleHindi: 'इदगामे सफ़वी',
      titleEnglish: 'Idgham Shafawi (Labial Assimilation with Ghunnah)',
      ruleNoteHindi:
          'जब मीम साकिन (مْ) के बाद हरकत वाला मीम (م) आए तो दोनों मीम एक में मिलकर गुन्ना के साथ पढ़े जाते हैं।',
      ruleNoteEnglish:
          'When Mim Sakin (مْ) is followed by a vowel-marked Mim (م), merge them into a single emphasized Mim with ghunnah.',
      ruleType: SafwiRuleType.idghamSafawi,
      items: <SafwiExampleItem>[
        // Row 1 (RTL: right to left)
        SafwiExampleItem(
          id: 'ids_r1_ilaykum_mursaluna',
          arabic: 'اِلَيْكُمْ مُرْسَلُونَ',
          hindiReading: 'इलैकुम मुरसलून',
          englishReading: 'Ilaykum Mursaluna',
          triggerLetterArabic: 'م',
          ruleType: SafwiRuleType.idghamSafawi,
          noteHindi: 'اِلَيْكُمْ के मीम साकिन के बाद مُرْسَلُونَ का मीम (مُ) आया है, यहाँ गुन्ना के साथ इदगाम होगा।',
          noteEnglish: 'Mim Sakin in Ilaykum meets Mim (مُ) in Mursaluna with ghunnah.',
        ),
        SafwiExampleItem(
          id: 'ids_r1_lahum_ma_yashauna',
          arabic: 'لَهُمْ مَا يَشَاءُونَ',
          hindiReading: 'लह़ुम मा यशाऊन',
          englishReading: 'Lahum Ma Yasha\'una',
          triggerLetterArabic: 'م',
          ruleType: SafwiRuleType.idghamSafawi,
          noteHindi: 'لَهُمْ के मीम साकिन के बाद مَا का मीम (مَا) आया है, यहाँ गुन्ना के साथ इदगाम होगा।',
          noteEnglish: 'Mim Sakin in Lahum meets Mim (مَا) with ghunnah.',
        ),

        // Row 2 (RTL: right to left)
        SafwiExampleItem(
          id: 'ids_r2_fi_qulubihim_maradun',
          arabic: 'فِي قُلُوبِهِمْ مَرَضٌ',
          hindiReading: 'फ़ी क़ुलूबिह़िम मरद़ुन',
          englishReading: 'Fi Qulubihim Maradun',
          triggerLetterArabic: 'م',
          ruleType: SafwiRuleType.idghamSafawi,
          noteHindi: 'قُلُوبِهِمْ के मीम साकिन के बाद مَرَضٌ का मीम (مَ) आया है, यहाँ गुन्ना के साथ इदगाम होगा।',
          noteEnglish: 'Mim Sakin in Qulubihim meets Mim (مَ) in Maradun with ghunnah.',
        ),
        SafwiExampleItem(
          id: 'ids_r2_fahum_mu_riduna',
          arabic: 'فَهُمْ مُعْرِضُونَ',
          hindiReading: 'फ़ह़ुम मुअरिद़ून',
          englishReading: 'Fahum Mu\'riduna',
          triggerLetterArabic: 'م',
          ruleType: SafwiRuleType.idghamSafawi,
          noteHindi: 'فَهُمْ के मीम साकिन के बाद مُعْرِضُونَ का मीम (مُ) आया है, यहाँ गुन्ना के साथ इदगाम होगा।',
          noteEnglish: 'Mim Sakin in Fahum meets Mim (مُ) in Mu\'riduna with ghunnah.',
        ),
      ],
    ),
  ];
}
