class RasmulKhatPart2Pair {
  final String id;
  final String rasmulKhatArabic;
  final String readingArabic;
  final String hindiReading;
  final String englishReading;
  final String noteHindi;
  final String noteEnglish;

  const RasmulKhatPart2Pair({
    required this.id,
    required this.rasmulKhatArabic,
    required this.readingArabic,
    required this.hindiReading,
    required this.englishReading,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class RasmulKhatPart2Block {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final List<RasmulKhatPart2Pair> pairs;

  const RasmulKhatPart2Block({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.pairs,
  });
}

class RasmulKhatPart2Data {
  static const String lessonTitleHindi = 'रसमूलख़त (भाग 2)';
  static const String lessonTitleEnglish = 'Rasmul Khat (Quranic Script Rules — Part 2)';
  static const String pageNumberLabel = '114';

  static const String ruleSummaryHindi =
      'रसमूलख़त के इन उदाहरणों में लिखे हुए अतिरिक्त चिह्नों या अलिफ़ को ध्यान में रखते हुए सही तलफ़्फ़ुज़ (उच्चारण) का अभ्यास करें।';

  static const String ruleSummaryEnglish =
      'Practice accurate pronunciation while accounting for extra script marks or Alif in Rasmul Khat.';

  // स्क्रीनशॉट (1000197446.jpg / पेज 114) के अनुसार दाएँ से बाएँ (RTL) क्रम में दोनों बॉक्सेस के 6 जोड़े
  static const List<RasmulKhatPart2Block> blocks = <RasmulKhatPart2Block>[
    RasmulKhatPart2Block(
      id: 'rk2_block_1',
      titleHindi: 'रसमूलख़त मिसालें — बॉक्स 1',
      titleEnglish: 'Rasmul Khat Examples — Box 1',
      pairs: <RasmulKhatPart2Pair>[
        RasmulKhatPart2Pair(
          id: 'rk2_b1_thamuda',
          rasmulKhatArabic: 'ثَمُوْدَاْ',
          readingArabic: 'ثَمُوْدَ',
          hindiReading: 'समूदा',
          englishReading: 'Thamuda',
          noteHindi: 'वाव मद्दा को दो हरकात खींचकर और दाल पर ज़बर (دَ) के साथ पढ़ेंगे।',
          noteEnglish: 'Prolong Waw Madd for two counts and pronounce Dal with Fatha (دَ).',
        ),
        RasmulKhatPart2Pair(
          id: 'rk2_b1_litatlu',
          rasmulKhatArabic: 'لِتَتْلُوَاْ',
          readingArabic: 'لِتَتْلُوْا',
          hindiReading: 'लितत्लू',
          englishReading: 'Li-tatlu',
          noteHindi: 'आख़िर में लिखा हुआ अलिफ़ पढ़ने में नहीं आता; वाव मद्दा को खींचकर पढ़ेंगे।',
          noteEnglish: 'Trailing written Alif is silent; prolong Waw Madd.',
        ),
        RasmulKhatPart2Pair(
          id: 'rk2_b1_lan_nad_u',
          rasmulKhatArabic: 'لَنْ نَّدْعُوَاْ',
          readingArabic: 'لَنْ نَّدْعُوْا',
          hindiReading: 'लन्नदऊ',
          englishReading: 'Lan Nad\'u',
          noteHindi: 'नून साकिन का नून में इदगाम (गुन्ना के साथ) और दाल पर क़लक़ला होगा।',
          noteEnglish: 'Assimilate Noon Sakin into Nun with ghunnah and apply qalqalah on Dal.',
        ),
      ],
    ),

    RasmulKhatPart2Block(
      id: 'rk2_block_2',
      titleHindi: 'रसमूलख़त मिसालें — बॉक्स 2',
      titleEnglish: 'Rasmul Khat Examples — Box 2',
      pairs: <RasmulKhatPart2Pair>[
        RasmulKhatPart2Pair(
          id: 'rk2_b2_lishay_in',
          rasmulKhatArabic: 'لِشَا۟يْءٍ',
          readingArabic: 'لِشَيْءٍ',
          hindiReading: 'लिशैइन',
          englishReading: 'Li-shay\'in',
          noteHindi: 'या लीन को नरमी से और आख़िर में तनवीन के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce Ya Leen softly and conclude with Tanween.',
        ),
        RasmulKhatPart2Pair(
          id: 'rk2_b2_lakinna',
          rasmulKhatArabic: 'لٰكِنَّاْ',
          readingArabic: 'لٰكِنَّ',
          hindiReading: 'लाकिन्ना',
          englishReading: 'Lakinna',
          noteHindi: 'नून पर तशदीद (نَّ) के कारण गुन्ना के साथ पढ़ेंगे; अलिफ़ लिखावट का हिस्सा है।',
          noteEnglish: 'Pronounce with ghunnah on Shadda (نَّ); final Alif is orthographic.',
        ),
        RasmulKhatPart2Pair(
          id: 'rk2_b2_la_adhabhannahu',
          rasmulKhatArabic: 'لَاَذْبَحَنَّهٗ',
          readingArabic: 'لَاَذْبَحَنَّهٗ',
          hindiReading: 'लअज़बह़न्नह़ू',
          englishReading: 'La-adhbahannahu',
          noteHindi: 'ज़ाल को नरमी से, नून पर गुन्ना और आख़िर की हा को खींचकर पढ़ेंगे।',
          noteEnglish: 'Pronounce Dhal softly, apply ghunnah on Nun, and prolong final Ha.',
        ),
      ],
    ),
  ];
}
