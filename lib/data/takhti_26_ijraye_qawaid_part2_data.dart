class Takhti26Part2Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final List<String> appliedRulesHindi;
  final String noteHindi;
  final String noteEnglish;

  const Takhti26Part2Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.appliedRulesHindi,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class Takhti26Part2Row {
  final String id;
  final List<Takhti26Part2Item> items;

  const Takhti26Part2Row({
    required this.id,
    required this.items,
  });
}

class Takhti26IjrayeQawaidPart2Data {
  static const String subTitleHindi = 'इजराये कवाएद';
  static const String subTitleEnglish = 'Ijraye Qawaid (Practical Application — Continued)';

  static const String pageNumberLabel = '120';

  static const String ruleSummaryHindi =
      'इन आयतों और शब्दों में तशदीद, लाम शम्सी, रा पुर, वाव लीन, इख़फ़ा व वक़्फ़ के चिह्नों (जैसे صلہ / قف / ॰) के साथ सही तिलावत का अभ्यास करें।';

  static const String ruleSummaryEnglish =
      'Practice accurate recitation across these phrases and verses applying Shadda, Shamsi Lam, heavy Ra, Waw Leen, Ikhfa, and stop signs.';

  // स्क्रीनशॉट (1000197454.jpg / पेज 120) के अनुसार सभी 7 पंक्तियाँ
  static const List<Takhti26Part2Row> rows = <Takhti26Part2Row>[
    // Row 1 (RTL: right to left)
    Takhti26Part2Row(
      id: 't26_p2_row_1',
      items: <Takhti26Part2Item>[
        Takhti26Part2Item(
          id: 't26_p2_r1_alladhi',
          arabic: 'اَلَّذِي',
          hindiReading: 'अल्लज़ी',
          englishReading: 'Alladhi',
          appliedRulesHindi: <String>['लाम शम्सी', 'ज़ाल नरम'],
          noteHindi: 'लाम पर तशदीद और ज़ाल को नरमी के साथ खींचकर पढ़ेंगे।',
          noteEnglish: 'Emphasize Shadda on Lam and pronounce Dhal softly with prolongation.',
        ),
        Takhti26Part2Item(
          id: 't26_p2_r1_lumazatin',
          arabic: 'لُمَزَةٍ',
          hindiReading: 'लुमज़तिन',
          englishReading: 'Lumazatin',
          appliedRulesHindi: <String>['ज़ाय नरम', 'तनवीन'],
          noteHindi: 'ज़ाय को सीटी की आवाज़ के बिना और आख़िर में तनवीन पढ़ेंगे।',
          noteEnglish: 'Pronounce Za cleanly and conclude with Tanween.',
        ),
        Takhti26Part2Item(
          id: 't26_p2_r1_humazatin',
          arabic: 'هُمَزَةٍ',
          hindiReading: 'ह़ुमज़तिन',
          englishReading: 'Humazatin',
          appliedRulesHindi: <String>['ह़ा हलक़ी', 'तनवीन'],
          noteHindi: 'शुरुआत की हा को हलक़ से साफ़ और आख़िर में तनवीन पढ़ेंगे।',
          noteEnglish: 'Pronounce initial Ha clearly from the throat and end with Tanween.',
        ),
      ],
    ),

    // Row 2
    Takhti26Part2Row(
      id: 't26_p2_row_2',
      items: <Takhti26Part2Item>[
        Takhti26Part2Item(
          id: 't26_p2_r2_ihdinas_siratal_mustaqima',
          arabic: 'اِهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ ॰',
          hindiReading: 'इहदिनस सिरात़ल मुस्तक़ीम',
          englishReading: 'Ihdinas-Siratal-Mustaqim',
          appliedRulesHindi: <String>['लाम शम्सी', 'साद पुर', 'क़ाफ़ पुर', 'वक़्फ़'],
          noteHindi: 'الصِّرَاطَ में लाम शम्सी व साद पुर, और الْمُسْتَقِيمَ में क़ाफ़ पुर व ठहरने पर मीम साकिन होगा।',
          noteEnglish: 'Shamsi Lam and heavy Sad in As-Sirata, heavy Qaf in Al-Mustaqima, and sakin Mim on stop.',
        ),
      ],
    ),

    // Row 3
    Takhti26Part2Row(
      id: 't26_p2_row_3',
      items: <Takhti26Part2Item>[
        Takhti26Part2Item(
          id: 't26_p2_r3_la_tahmilu_rizqaha',
          arabic: 'لَا تَحْمِلُ رِزْقَهَا',
          hindiReading: 'ला तह़मिलु रिज़क़ह़ा',
          englishReading: 'La Tahmilu Rizqaha',
          appliedRulesHindi: <String>['रा बारीक', 'क़ाफ़ पुर', 'मद'],
          noteHindi: 'رِزْقَهَا में रा ज़ेर के कारण बारीक और क़ाफ़ पुर पढ़ा जाएगा।',
          noteEnglish: 'Ra with Kasra is light (Bareek) while Qaf is heavy (Pur) in Rizqaha.',
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    Takhti26Part2Row(
      id: 't26_p2_row_4',
      items: <Takhti26Part2Item>[
        Takhti26Part2Item(
          id: 't26_p2_r4_wa_la_ajru',
          arabic: 'وَلَاَجْرُ',
          hindiReading: 'वलअजरु',
          englishReading: 'Wa La-Ajru',
          appliedRulesHindi: <String>['जीम क़लक़ला', 'रा पुर'],
          noteHindi: 'जीम साकिन पर क़लक़ला और रा पेश के कारण पुर होगा।',
          noteEnglish: 'Qalqalah on sakin Jim and heavy Ra with Damma.',
        ),
        Takhti26Part2Item(
          id: 't26_p2_r4_allahu_yarzuquha',
          arabic: 'اللّٰهُ يَرْزُقُهَا',
          hindiReading: 'अल्लाहु यरज़ुक़ुह़ा',
          englishReading: 'Allahu Yarzuquha',
          appliedRulesHindi: <String>['लफ़्ज़े अल्लाह पुर', 'रा पुर', 'क़ाफ़ पुर'],
          noteHindi: 'लफ़्ज़े अल्लाह पुर, और يَرْزُقُهَا में रा व क़ाफ़ दोनों पुर पढ़े जाएँगे।',
          noteEnglish: 'Heavy Lafze Allah, plus heavy Ra and heavy Qaf in Yarzuquha.',
        ),
      ],
    ),

    // Row 5
    Takhti26Part2Row(
      id: 't26_p2_row_5',
      items: <Takhti26Part2Item>[
        Takhti26Part2Item(
          id: 't26_p2_r5_al_akhirati_akbaru',
          arabic: 'الْاٰخِرَةِ اَكْبَرُ ॰',
          hindiReading: 'अलआख़िरति अकबरु',
          englishReading: 'Al-Akhirathi Akbar',
          appliedRulesHindi: <String>['लाम क़मरी', 'ख़ा पुर', 'बा क़लक़ला', 'रा पुर'],
          noteHindi: 'الْاٰخِرَةِ में लाम क़मरी व ख़ा पुर, और اَكْبَرُ में बा पर क़लक़ला व रा पुर होगा।',
          noteEnglish: 'Qamari Lam and heavy Kha in Al-Akhirathi; qalqalah on Ba and heavy Ra in Akbar.',
        ),
      ],
    ),

    // Row 6
    Takhti26Part2Row(
      id: 't26_p2_row_6',
      items: <Takhti26Part2Item>[
        Takhti26Part2Item(
          id: 't26_p2_r6_law_kanu_ya_lamuna',
          arabic: 'لَوْ كَانُوا يَعْلَمُونَ ॰',
          hindiReading: 'लौ कानू यअलमून',
          englishReading: 'Law Kanu Ya\'lamun',
          appliedRulesHindi: <String>['वाव लीन', 'मद', 'वक़्फ़'],
          noteHindi: 'लौ में वाव लीन नरमी से, कानू में मद और ठहरने पर नून साकिन होगा।',
          noteEnglish: 'Soft Waw Leen in Law, Madd in Kanu, and sakin Nun upon stopping.',
        ),
      ],
    ),

    // Row 7
    Takhti26Part2Row(
      id: 't26_p2_row_7',
      items: <Takhti26Part2Item>[
        Takhti26Part2Item(
          id: 't26_p2_r7_fadhakkir_innama_anta_mudhakkirun',
          arabic: 'فَذَكِّرْ اِنَّمَا اَنْتَ مُذَكِّرٌ ॰',
          hindiReading: 'फ़ज़क्किर् इन्नमा अन्ता मुज़क्किरुन्',
          englishReading: 'Fadhakkir Innama Anta Mudhakkirun',
          appliedRulesHindi: <String>['तशदीद', 'नून मुशद्दद गुन्ना', 'इख़फ़ा', 'रा पुर'],
          noteHindi: 'اِنَّمَا में नून पर गुन्ना, اَنْتَ में नून साकिन पर इख़फ़ा और रा को पुर पढ़ेंगे।',
          noteEnglish: 'Ghunnah on Nun in Innama, Ikhfa on Noon Sakin in Anta, and heavy Ra.',
        ),
      ],
    ),
  ];
}
