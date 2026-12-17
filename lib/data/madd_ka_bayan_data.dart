enum MaddCategoryType {
  muttasil,
  munfasil,
  lazim,
}

class MaddExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final MaddCategoryType category;

  const MaddExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.category,
  });
}

class MaddCategorySection {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String ruleNoteHindi;
  final String ruleNoteEnglish;
  final MaddCategoryType category;
  final List<MaddExampleItem> items;

  const MaddCategorySection({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.ruleNoteHindi,
    required this.ruleNoteEnglish,
    required this.category,
    required this.items,
  });
}

class MaddKaBayanData {
  static const String lessonTitleHindi = 'मद का बयान';
  static const String lessonTitleEnglish = 'Rules of Madd (Prolongation)';
  static const String pageNumberLabel = '97';

  static const String hijjeNoteHindi =
      'इस के हिज्जे हिदायत तख़्ती नम्बर 19 मे देखिये ।';
  static const String hijjeNoteEnglish =
      'See the spelling/syllabication instructions for this in Takhti Number 19.';

  // स्क्रीनशॉट (1000197424.jpg / पेज 97) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 3 प्रकार
  static const List<MaddCategorySection> sections = <MaddCategorySection>[
    MaddCategorySection(
      id: 'madd_muttasil',
      titleHindi: 'मद्दे मुत्तसिल',
      titleEnglish: 'Madd Muttasil (Connected Madd)',
      ruleNoteHindi:
          'हर्फ़े मद्दा के बाद उसी शब्द में हमज़ा (ء) आए तो मद्दे मुत्तसिल होता है।',
      ruleNoteEnglish:
          'Occurs when a Madd letter is followed by Hamza (ء) within the same word.',
      category: MaddCategoryType.muttasil,
      items: <MaddExampleItem>[
        MaddExampleItem(
          id: 'mutt_jaa',
          arabic: 'جَاءَ',
          hindiReading: 'जाअ',
          englishReading: 'Ja\'a',
          category: MaddCategoryType.muttasil,
        ),
        MaddExampleItem(
          id: 'mutt_siiat',
          arabic: 'سِيْئَتْ',
          hindiReading: 'सीइअत',
          englishReading: 'Si\'at',
          category: MaddCategoryType.muttasil,
        ),
        MaddExampleItem(
          id: 'mutt_suu',
          arabic: 'سُوْءُ',
          hindiReading: 'सूउ',
          englishReading: 'Su\'u',
          category: MaddCategoryType.muttasil,
        ),
      ],
    ),

    MaddCategorySection(
      id: 'madd_munfasil',
      titleHindi: 'मद्दे मुन्फ़सिल',
      titleEnglish: 'Madd Munfasil (Separated Madd)',
      ruleNoteHindi:
          'हर्फ़े मद्दा के बाद अगले शब्द की शुरुआत में हमज़ा (ا / ء) आए तो मद्दे मुन्फ़सिल होता है।',
      ruleNoteEnglish:
          'Occurs when a Madd letter at the end of a word is followed by Hamza at the start of the next word.',
      category: MaddCategoryType.munfasil,
      items: <MaddExampleItem>[
        MaddExampleItem(
          id: 'munf_fi_amrina',
          arabic: 'فِيْ اَمْرِنَا',
          hindiReading: 'फ़ी अम्रिना',
          englishReading: 'Fi Amrina',
          category: MaddCategoryType.munfasil,
        ),
        MaddExampleItem(
          id: 'munf_la_ilaha',
          arabic: 'لَا اِلٰهَ',
          hindiReading: 'ला इलाह़',
          englishReading: 'La Ilaha',
          category: MaddCategoryType.munfasil,
        ),
        MaddExampleItem(
          id: 'munf_inna_anzalna',
          arabic: 'اِنَّا اَنْزَلْنَا',
          hindiReading: 'इन्ना अनज़लना',
          englishReading: 'Inna Anzalna',
          category: MaddCategoryType.munfasil,
        ),
      ],
    ),

    MaddCategorySection(
      id: 'madd_lazim',
      titleHindi: 'मद्दे लाज़िम',
      titleEnglish: 'Madd Lazim (Necessary Madd)',
      ruleNoteHindi:
          'हर्फ़े मद्दा के बाद लाज़िमी सुकून या तशदीद (ّ) आए तो मद्दे लाज़िम होता है जिसे लंबा खींचकर पढ़ा जाता है।',
      ruleNoteEnglish:
          'Occurs when a Madd letter is followed by a permanent Sukoon or Shadda (ّ), requiring full prolongation.',
      category: MaddCategoryType.lazim,
      items: <MaddExampleItem>[
        MaddExampleItem(
          id: 'laz_al_ana',
          arabic: 'اَلْـءٰنَ',
          hindiReading: 'अलआना',
          englishReading: 'Al-Ana',
          category: MaddCategoryType.lazim,
        ),
        MaddExampleItem(
          id: 'laz_hajjuka',
          arabic: 'حَاجُّوكَ',
          hindiReading: 'ह़ाज्जूका',
          englishReading: 'Hajjuka',
          category: MaddCategoryType.lazim,
        ),
        MaddExampleItem(
          id: 'laz_was_saffati',
          arabic: 'وَالصَّفَّتِ',
          hindiReading: 'वस्सफ़्फ़ाति',
          englishReading: 'Was-Saffati',
          category: MaddCategoryType.lazim,
        ),
      ],
    ),
  ];
}
