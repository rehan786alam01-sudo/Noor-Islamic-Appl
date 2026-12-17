class RasmulKhatPart1Pair {
  final String id;
  final String rasmulKhatArabic;
  final String readingArabic;
  final String hindiReading;
  final String englishReading;
  final String noteHindi;
  final String noteEnglish;

  const RasmulKhatPart1Pair({
    required this.id,
    required this.rasmulKhatArabic,
    required this.readingArabic,
    required this.hindiReading,
    required this.englishReading,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class RasmulKhatPart1Block {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final List<RasmulKhatPart1Pair> pairs;

  const RasmulKhatPart1Block({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.pairs,
  });
}

class RasmulKhatPart1Data {
  static const String lessonTitleHindi = 'रसमूलख़त (भाग 1)';
  static const String lessonTitleEnglish = 'Rasmul Khat (Quranic Script Rules — Part 1)';
  static const String pageNumberLabel = '113';

  static const String ruleSummaryHindi =
      'रसमूलख़त में कुछ अक्षर या चिह्न (जैसे अतिरिक्त अलिफ़ या हमज़ा की बैठान) लिखे हुए दिखते हैं, लेकिन पढ़ते समय उन्हें कायदे के अनुसार पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'In Rasmul Khat, certain written letters or seatings appear in script while pronunciation follows established recitation rules.';

  // स्क्रीनशॉट (1000197444.jpg / पेज 113) के अनुसार दाएँ से बाएँ (RTL) क्रम में दोनों बॉक्सेस के 6 जोड़े
  static const List<RasmulKhatPart1Block> blocks = <RasmulKhatPart1Block>[
    RasmulKhatPart1Block(
      id: 'rk1_block_1',
      titleHindi: 'रसमूलख़त मिसालें — बॉक्स 1',
      titleEnglish: 'Rasmul Khat Examples — Box 1',
      pairs: <RasmulKhatPart1Pair>[
        RasmulKhatPart1Pair(
          id: 'rk1_b1_afa_in_mata',
          rasmulKhatArabic: 'اَفَاِئِنْ مَّاتَ',
          readingArabic: 'اَفَئِنْ مَّاتَ',
          hindiReading: 'अफ़इम्मता',
          englishReading: 'Afa\'im-mata',
          noteHindi: 'लिखावट में अलिफ़/हमज़ा के रूप के बावजूद इदगाम व हरकात के अनुसार पढ़ेंगे।',
          noteEnglish: 'Read according to harakat and assimilation rules despite script seating.',
        ),
        RasmulKhatPart1Pair(
          id: 'rk1_b1_li_ila_allahi',
          rasmulKhatArabic: 'لَاِلٰى اللّٰهِ',
          readingArabic: 'لِاِلٰى اللّٰهِ',
          hindiReading: 'लिइलल्लाहि',
          englishReading: 'Li-ila Allahi',
          noteHindi: 'लाम के नीचे ज़ेर (لِ) के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce with Kasra (لِ) on Lam.',
        ),
        RasmulKhatPart1Pair(
          id: 'rk1_b1_an_tabu_a',
          rasmulKhatArabic: 'اَنْ تَبُوْءَاْ',
          readingArabic: 'اَنْ تَبُوْءَ',
          hindiReading: 'अन् तबूअ',
          englishReading: 'An Tabu\'a',
          noteHindi: 'आख़िर के अतिरिक्त अलिफ़ पर ज़बर (ءَ) के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce final Hamza with Fatha (ءَ) ignoring extra script Alif.',
        ),
      ],
    ),

    RasmulKhatPart1Block(
      id: 'rk1_block_2',
      titleHindi: 'रसमूलख़त मिसालें — बॉक्स 2',
      titleEnglish: 'Rasmul Khat Examples — Box 2',
      pairs: <RasmulKhatPart1Pair>[
        RasmulKhatPart1Pair(
          id: 'rk1_b2_min_nabi_i',
          rasmulKhatArabic: 'مِنْ نَّبَاِىْ',
          readingArabic: 'مِنْ نَّبِئْ',
          hindiReading: 'मिन्नबिइ',
          englishReading: 'Min Nabi\'i',
          noteHindi: 'नून साकिन का नून में इदगाम और आख़िर में हमज़ा (ئْ) पर रुकेंगे/पढ़ेंगे।',
          noteEnglish: 'Assimilate Noon Sakin into Nun and pronounce final Hamza.',
        ),
        RasmulKhatPart1Pair(
          id: 'rk1_b2_mala_ihi',
          rasmulKhatArabic: 'مَلَاِئِهِ',
          readingArabic: 'مَلَئِهِ',
          hindiReading: 'मलइह़ि',
          englishReading: 'Mala\'ihi',
          noteHindi: 'हमज़ा की बैठान के अनुसार सही हरकत के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce with proper harakat on Hamza.',
        ),
        RasmulKhatPart1Pair(
          id: 'rk1_b2_wa_la_awda_u',
          rasmulKhatArabic: 'وَلَا اَوْضَعُوْا',
          readingArabic: 'وَلَا اَوْضَعُوْا',
          hindiReading: 'वला अवद़ऊ',
          englishReading: 'Wa La Awda\'u',
          noteHindi: 'द़ाद को पुर (मोटी आवाज़) और आख़िर के अलिफ़ को साइलेंट रखेंगे।',
          noteEnglish: 'Pronounce Dad heavy (Pur) and keep final Alif silent.',
        ),
      ],
    ),
  ];
}
