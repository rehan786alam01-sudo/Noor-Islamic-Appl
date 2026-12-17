class RasmulKhatPart4Pair {
  final String id;
  final String rasmulKhatArabic;
  final String readingArabic;
  final String hindiReading;
  final String englishReading;
  final String noteHindi;
  final String noteEnglish;

  const RasmulKhatPart4Pair({
    required this.id,
    required this.rasmulKhatArabic,
    required this.readingArabic,
    required this.hindiReading,
    required this.englishReading,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class RasmulKhatPart4Group {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final List<RasmulKhatPart4Pair> pairs;

  const RasmulKhatPart4Group({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.pairs,
  });
}

class RasmulKhatPart4Data {
  static const String lessonTitleHindi = 'रसमूलख़त (भाग 4)';
  static const String lessonTitleEnglish = 'Rasmul Khat (Quranic Script Rules — Part 4)';
  static const String pageNumberLabel = '116';

  static const String ruleSummaryHindi =
      'रसमूलख़त में खड़ी ज़बर (ٰ) या वाव पर खड़ी ज़बर (وٰ) को अलिफ़ मद्दा (ا) की तरह खींचकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'In Rasmul Khat, vertical Fatha (ٰ) or Waw with vertical Fatha (وٰ) is prolonged like Alif Maddah.';

  // स्क्रीनशॉट (1000197450.jpg / पेज 116) के अनुसार सभी 4 खंडों के 7 जोड़े
  static const List<RasmulKhatPart4Group> groups = <RasmulKhatPart4Group>[
    RasmulKhatPart4Group(
      id: 'rk4_group_1',
      titleHindi: 'रसमूलख़त आयत मिसाल',
      titleEnglish: 'Rasmul Khat Ayah Example',
      pairs: <RasmulKhatPart4Pair>[
        RasmulKhatPart4Pair(
          id: 'rk4_g1_wa_la_ana_abidun',
          rasmulKhatArabic: 'وَلَا اَنَا عَابِدٌ مَّا عَبَدْتُمْ',
          readingArabic: 'وَلَا اَنَ عَابِدٌ مَّا عَبَدْتُمْ',
          hindiReading: 'वला अना आबिदुम मा अबदतुम',
          englishReading: 'Wa La Ana \'Abidum-ma \'Abadtum',
          noteHindi: 'अलिफ़ के ऊपर गोल चिह्न होने पर मिलाते समय अलिफ़ को छोटा/साइलेंट रखने व तनवीन के इदगाम का ध्यान रखें।',
          noteEnglish: 'Observe script mark on Alif when joining and apply Idgham on Tanween.',
        ),
      ],
    ),

    RasmulKhatPart4Group(
      id: 'rk4_group_2',
      titleHindi: 'खड़ी या (ٰى) — अलिफ़ मद्दा उच्चारण',
      titleEnglish: 'Alif Maqsura (ٰى) — Alif Madd Pronunciation',
      pairs: <RasmulKhatPart4Pair>[
        RasmulKhatPart4Pair(
          id: 'rk4_g2_musa',
          rasmulKhatArabic: 'مُوْسٰى',
          readingArabic: 'مُوْسَا',
          hindiReading: 'मूसा',
          englishReading: 'Musa',
          noteHindi: 'आख़िर में खड़ी या (ٰى) को अलिफ़ की तरह खींचकर पढ़ेंगे।',
          noteEnglish: 'Prolong final Alif Maqsura (ٰى) like Alif Maddah.',
        ),
        RasmulKhatPart4Pair(
          id: 'rk4_g2_isa',
          rasmulKhatArabic: 'عِيْسٰى',
          readingArabic: 'عِيْسَا',
          hindiReading: 'ईसा',
          englishReading: '\'Isa',
          noteHindi: 'आख़िर में खड़ी या (ٰى) को अलिफ़ की तरह खींचकर पढ़ेंगे।',
          noteEnglish: 'Prolong final Alif Maqsura (ٰى) like Alif Maddah.',
        ),
      ],
    ),

    RasmulKhatPart4Group(
      id: 'rk4_group_3',
      titleHindi: 'वाव पर खड़ी ज़बर (وٰ) — भाग 1',
      titleEnglish: 'Waw with Vertical Fatha (وٰ) — Group 1',
      pairs: <RasmulKhatPart4Pair>[
        RasmulKhatPart4Pair(
          id: 'rk4_g3_zakata',
          rasmulKhatArabic: 'زَكٰوةَ',
          readingArabic: 'زَكَاةَ',
          hindiReading: 'ज़काता',
          englishReading: 'Zakata',
          noteHindi: 'वाव पर खड़ी ज़बर (وٰ) को अलिफ़ की आवाज़ (का) में खींचकर पढ़ेंगे।',
          noteEnglish: 'Pronounce Waw with vertical Fatha (وٰ) as a long "ka" sound.',
        ),
        RasmulKhatPart4Pair(
          id: 'rk4_g3_salata',
          rasmulKhatArabic: 'صَلٰوةَ',
          readingArabic: 'صَلَاةَ',
          hindiReading: 'सलाता',
          englishReading: 'Salata',
          noteHindi: 'साद को पुर और वाव पर खड़ी ज़बर को अलिफ़ की तरह खींचकर पढ़ेंगे।',
          noteEnglish: 'Pronounce Sad heavy and prolong Waw with vertical Fatha like Alif.',
        ),
      ],
    ),

    RasmulKhatPart4Group(
      id: 'rk4_group_4',
      titleHindi: 'वाव पर खड़ी ज़बर (وٰ) — भाग 2',
      titleEnglish: 'Waw with Vertical Fatha (وٰ) — Group 2',
      pairs: <RasmulKhatPart4Pair>[
        RasmulKhatPart4Pair(
          id: 'rk4_g4_hayati',
          rasmulKhatArabic: 'حَيٰوةِ',
          readingArabic: 'حَيَاةِ',
          hindiReading: 'ह़याति',
          englishReading: 'Hayati',
          noteHindi: 'वाव पर खड़ी ज़बर को अलिफ़ की आवाज़ (या) में खींचकर पढ़ेंगे।',
          noteEnglish: 'Prolong Waw with vertical Fatha as a long "ya" sound.',
        ),
        RasmulKhatPart4Pair(
          id: 'rk4_g4_mishkati',
          rasmulKhatArabic: 'مِشْكٰوةِ',
          readingArabic: 'मِشْكَاةِ',
          hindiReading: 'मिशकाति',
          englishReading: 'Mishkati',
          noteHindi: 'वाव पर खड़ी ज़बर को अलिफ़ की आवाज़ (का) में खींचकर पढ़ेंगे।',
          noteEnglish: 'Prolong Waw with vertical Fatha as a long "ka" sound.',
        ),
      ],
    ),
  ];
}
