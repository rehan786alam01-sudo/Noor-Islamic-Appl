class RasmulKhatPart3Pair {
  final String id;
  final String rasmulKhatArabic;
  final String readingArabic;
  final String hindiReading;
  final String englishReading;
  final String noteHindi;
  final String noteEnglish;

  const RasmulKhatPart3Pair({
    required this.id,
    required this.rasmulKhatArabic,
    required this.readingArabic,
    required this.hindiReading,
    required this.englishReading,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class RasmulKhatPart3Row {
  final String id;
  final List<RasmulKhatPart3Pair> pairs;

  const RasmulKhatPart3Row({
    required this.id,
    required this.pairs,
  });
}

class RasmulKhatPart3Data {
  static const String lessonTitleHindi = 'रसमूलख़त (भाग 3)';
  static const String lessonTitleEnglish = 'Rasmul Khat (Quranic Script Rules — Part 3)';
  static const String pageNumberLabel = '115';

  static const String ruleSummaryHindi =
      'रसमूलख़त के इन उदाहरणों में अतिरिक्त अलिफ़ (اْ) या हमज़ा के चिह्नों को देखते हुए सही उच्चारण का अभ्यास करें।';

  static const String ruleSummaryEnglish =
      'Practice accurate pronunciation while observing orthographic Alif (اْ) or Hamza seatings in Rasmul Khat.';

  // स्क्रीनशॉट (1000197448.jpg / पेज 115) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 3 पंक्तियाँ (कुल 9 जोड़े)
  static const List<RasmulKhatPart3Row> rows = <RasmulKhatPart3Row>[
    // Row 1 (RTL: right to left)
    RasmulKhatPart3Row(
      id: 'rk3_row_1',
      pairs: <RasmulKhatPart3Pair>[
        RasmulKhatPart3Pair(
          id: 'rk3_r1_liyarbu_fi',
          rasmulKhatArabic: 'لِيَرْبُوَاْ فِيْ',
          readingArabic: 'لِيَرْبُوْا فِيْ',
          hindiReading: 'लियरबू फ़ी',
          englishReading: 'Liyarbu Fi',
          noteHindi: 'वाव के बाद लिखा अलिफ़ पढ़ने में नहीं आता; वाव मद्दा को खींचकर पढ़ेंगे।',
          noteEnglish: 'Written Alif after Waw is silent; prolong Waw Madd.',
        ),
        RasmulKhatPart3Pair(
          id: 'rk3_r1_li_ilal_jahim',
          rasmulKhatArabic: 'لَاِلَى الْجَحِيمِ',
          readingArabic: 'لِاِلَى الْجَحِيمِ',
          hindiReading: 'लिइलल जह़ीम',
          englishReading: 'Li-ilal-Jahim',
          noteHindi: 'लाम के नीचे ज़ेर (لِ) के साथ साफ़ पढ़ेंगे।',
          noteEnglish: 'Pronounce clearly with Kasra (لِ) on Lam.',
        ),
        RasmulKhatPart3Pair(
          id: 'rk3_r1_liyablu',
          rasmulKhatArabic: 'لِيَبْلُوَاْ',
          readingArabic: 'لِيَبْلُوْا',
          hindiReading: 'लियब्लू',
          englishReading: 'Liyablu',
          noteHindi: 'बा पर क़लक़ला और वाव के बाद अतिरिक्त अलिफ़ को साइलेंट रखेंगे।',
          noteEnglish: 'Apply qalqalah on Ba and keep trailing Alif silent.',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    RasmulKhatPart3Row(
      id: 'rk3_row_2',
      pairs: <RasmulKhatPart3Pair>[
        RasmulKhatPart3Pair(
          id: 'rk3_r2_nablu',
          rasmulKhatArabic: 'نَبْلُوَاْ',
          readingArabic: 'نَبْلُوْا',
          hindiReading: 'नब्लू',
          englishReading: 'Nablu',
          noteHindi: 'बा पर क़लक़ला और वाव मद्दा को खींचकर पढ़ेंगे।',
          noteEnglish: 'Apply qalqalah on Ba and prolong Waw Madd.',
        ),
        RasmulKhatPart3Pair(
          id: 'rk3_r2_bi_sa_lismu',
          rasmulKhatArabic: 'بِئْسَاْ لِاسْمُ',
          readingArabic: 'بِئْسَ لِاسْمُ',
          hindiReading: 'बिइसा लिस्मु',
          englishReading: 'Bi\'sa Lismu',
          noteHindi: 'सीन पर ज़बर (سَ) के साथ पढ़ेंगे और लाम के नीचे ज़ेर का ध्यान रखेंगे।',
          noteEnglish: 'Pronounce Sin with Fatha (سَ) and observe Kasra on Lam.',
        ),
        RasmulKhatPart3Pair(
          id: 'rk3_r2_la_antum_ashaddu',
          rasmulKhatArabic: 'لَاَنْتُمْ اَشَدُّ',
          readingArabic: 'لَاَنْتُمْ اَشَدُّ',
          hindiReading: 'लअन्तुम अशद्दु',
          englishReading: 'La-antum Ashaddu',
          noteHindi: 'नून साकिन पर इख़फ़ा व गुन्ना और दाल पर तशदीद का ध्यान रखेंगे।',
          noteEnglish: 'Apply Ikhfa with ghunnah on Noon Sakin and emphasize Shadda on Dal.',
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    RasmulKhatPart3Row(
      id: 'rk3_row_3',
      pairs: <RasmulKhatPart3Pair>[
        RasmulKhatPart3Pair(
          id: 'rk3_r3_salasila',
          rasmulKhatArabic: 'سَلَا سِلَاْ',
          readingArabic: 'سَلَا سِلَا',
          hindiReading: 'सला सिला',
          englishReading: 'Salasila',
          noteHindi: 'रसमूलख़त व वक़्फ़/पढ़ने के नियम के अनुसार स्पष्ट उच्चारण करें।',
          noteEnglish: 'Practice clear pronunciation according to script and recitation rules.',
        ),
        RasmulKhatPart3Pair(
          id: 'rk3_r3_qawarira',
          rasmulKhatArabic: 'قَوَارِيرَاْ',
          readingArabic: 'قَوَارِيرَ',
          hindiReading: 'क़वारीरा',
          englishReading: 'Qawarira',
          noteHindi: 'क़ाफ़ को पुर और आख़िर में ज़बर के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce Qaf heavy and end with Fatha.',
        ),
        RasmulKhatPart3Pair(
          id: 'rk3_r3_mala_ihim',
          rasmulKhatArabic: 'مَلَا۟ئِهِمْ',
          readingArabic: 'مَلَئِهِمْ',
          hindiReading: 'मलइह़िम',
          englishReading: 'Mala\'ihim',
          noteHindi: 'हमज़ा की बैठान के अनुसार सही हरकत के साथ पढ़ेंगे।',
          noteEnglish: 'Pronounce Hamza with its proper harakat.',
        ),
      ],
    ),
  ];
}
