class Takhti26Part1Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final List<String> appliedRulesHindi;
  final String noteHindi;
  final String noteEnglish;

  const Takhti26Part1Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.appliedRulesHindi,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class Takhti26Part1Row {
  final String id;
  final List<Takhti26Part1Item> items;

  const Takhti26Part1Row({
    required this.id,
    required this.items,
  });
}

class Takhti26IjrayeQawaidPart1Data {
  static const String takhtiTitleHindi = '26 तख़्ती नम्बर';
  static const String takhtiTitleEnglish = 'Takhti Number 26';

  static const String subTitleHindi = 'इजराये कवाएद';
  static const String subTitleEnglish = 'Ijraye Qawaid (Practical Application of Rules)';

  static const String pageNumberLabel = '119';

  static const String ruleSummaryHindi =
      'इजराये कवाएद में तजवीद के सभी नियमों (मद, तशदीद, गुन्ना, लाम शम्सी/क़मरी, रा और वक़्फ़) को शब्दों व आयतों में लागू करके पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'Ijraye Qawaid applies tajwid rules—Madd, Shadda, ghunnah, Shamsi/Qamari Lam, Ra, and stopping—to Quranic words and verses.';

  // स्क्रीनशॉट (1000197452.jpg / पेज 119) के अनुसार सभी 7 पंक्तियाँ
  static const List<Takhti26Part1Row> rows = <Takhti26Part1Row>[
    // Row 1 (RTL: right to left)
    Takhti26Part1Row(
      id: 't26_p1_row_1',
      items: <Takhti26Part1Item>[
        Takhti26Part1Item(
          id: 't26_p1_r1_malaikatu',
          arabic: 'مَلٰئِكَةُ',
          hindiReading: 'मलआइकतु',
          englishReading: 'Mala\'ikatu',
          appliedRulesHindi: <String>['खड़ी ज़बर', 'हमज़ा'],
          noteHindi: 'लाम के बाद खड़ी ज़बर को अलिफ़ की तरह और हमज़ा को स्पष्ट पढ़ेंगे।',
          noteEnglish: 'Prolong vertical Fatha after Lam and pronounce Hamza clearly.',
        ),
        Takhti26Part1Item(
          id: 't26_p1_r1_hadaiqa',
          arabic: 'حَدَائِقَ',
          hindiReading: 'ह़दाइक़ा',
          englishReading: 'Hada\'iqa',
          appliedRulesHindi: <String>['मद', 'क़ाफ़ पुर'],
          noteHindi: 'अलिफ़ मद्दा के बाद हमज़ा और आख़िर में क़ाफ़ को पुर पढ़ेंगे।',
          noteEnglish: 'Observe Alif Madd before Hamza and pronounce Qaf heavy.',
        ),
        Takhti26Part1Item(
          id: 't26_p1_r1_jazaan',
          arabic: 'جَزَاءً',
          hindiReading: 'जज़ाअन',
          englishReading: 'Jaza\'an',
          appliedRulesHindi: <String>['मद', 'तनवीन'],
          noteHindi: 'अलिफ़ मद्दा और आख़िर में तनवीन के सही उच्चारण का ध्यान रखें।',
          noteEnglish: 'Observe Alif Madd and accurate Tanween pronunciation.',
        ),
      ],
    ),

    // Row 2
    Takhti26Part1Row(
      id: 't26_p1_row_2',
      items: <Takhti26Part1Item>[
        Takhti26Part1Item(
          id: 't26_p1_r2_ulaika_inna_ataynakal_kawthar',
          arabic: 'اُولٰئِكَ اِنَّا اَعْطَيْنٰكَ الْكَوْثَرَ ॰',
          hindiReading: 'उलाइका इन्ना अअत़यनाकल कौसर',
          englishReading: 'Ula\'ika Inna A\'taynakal-Kawthar',
          appliedRulesHindi: <String>['मद', 'नून मुशद्दद गुन्ना', 'वाव लीन', 'रा पुर'],
          noteHindi: 'اِنَّا में नून पर गुन्ना, الْكَوْثَرَ में वाव लीन और रा को पुर पढ़ेंगे।',
          noteEnglish: 'Apply ghunnah on Nun in Inna, soft Waw Leen, and heavy Ra in Al-Kawthar.',
        ),
      ],
    ),

    // Row 3
    Takhti26Part1Row(
      id: 't26_p1_row_3',
      items: <Takhti26Part1Item>[
        Takhti26Part1Item(
          id: 't26_p1_r3_wa_kullu_amrin_mustaqarrun',
          arabic: 'وَكُلُّ اَمْرٍ مُّسْتَقَرٌّ ॰',
          hindiReading: 'वकुल्लु अमरिम मुस्तक़ररुन्',
          englishReading: 'Wa Kullu Amrim-Mustaqarrun',
          appliedRulesHindi: <String>['तशदीद', 'इदगाम मीम गुन्ना', 'रा पुर', 'वक़्फ़'],
          noteHindi: 'اَمْرٍ مُّسْتَقَرٌّ में मीम का गुन्ना के साथ इदगाम और रा को पुर पढ़ेंगे।',
          noteEnglish: 'Apply ghunnah assimilation into Mim and pronounce Ra heavy.',
        ),
      ],
    ),

    // Row 4
    Takhti26Part1Row(
      id: 't26_p1_row_4',
      items: <Takhti26Part1Item>[
        Takhti26Part1Item(
          id: 't26_p1_r4_alladhina_hum_yurauna',
          arabic: 'اَلَّذِينَ هُمْ يُرَاءُونَ ॰',
          hindiReading: 'अल्लज़ीना ह़ुम युराऊन',
          englishReading: 'Alladhina Hum Yura\'una',
          appliedRulesHindi: <String>['लाम शम्सी', 'इज़्हारे सफ़वी', 'मद'],
          noteHindi: 'هُمْ के मीम साकिन पर साफ़ इज़्हार और يُرَاءُونَ में मद का ध्यान रखें।',
          noteEnglish: 'Pronounce Mim Sakin clearly in Hum and observe prolongation in Yura\'una.',
        ),
      ],
    ),

    // Row 5
    Takhti26Part1Row(
      id: 't26_p1_row_5',
      items: <Takhti26Part1Item>[
        Takhti26Part1Item(
          id: 't26_p1_r5_tanazzalul_malaikatu_war_ruhu_fiha',
          arabic: 'تَنَزَّلُ الْمَلٰئِكَةُ وَالرُّوحُ فِيهَا',
          hindiReading: 'तनज़्ज़लुल मलआइकतु वर्रूह़ु फ़ीह़ा',
          englishReading: 'Tanazzalul-Mala\'ikatu War-Ruhu Fiha',
          appliedRulesHindi: <String>['तशदीद', 'लाम क़मरी', 'लाम शम्सी', 'रा पुर'],
          noteHindi: 'تَنَزَّلُ में ज़ा पर तशदीद, الْمَلٰئِكَةُ में लाम क़मरी और وَالرُّوحُ में लाम शम्सी व रा पुर होगा।',
          noteEnglish: 'Shadda on Za, Qamari Lam in Al-Mala\'ikatu, and Shamsi Lam with heavy Ra in War-Ruhu.',
        ),
      ],
    ),

    // Row 6
    Takhti26Part1Row(
      id: 't26_p1_row_6',
      items: <Takhti26Part1Item>[
        Takhti26Part1Item(
          id: 't26_p1_r6_bi_idhni_rabbihim_min_kulli_amrin',
          arabic: 'بِاِذْنِ رَبِّهِمْ مِّنْ كُلِّ اَمْرٍ ॰',
          hindiReading: 'बिइज़नि रब्बिह़िम मिन कुल्लि अमरिन्',
          englishReading: 'Bi-Idhni Rabbihim Min Kulli Amrin',
          appliedRulesHindi: <String>['रा पुर', 'इदगाम मीम गुन्ना', 'इख़फ़ा'],
          noteHindi: 'رَبِّهِمْ के मीम साकिन का مِّنْ के मीम में गुन्ना के साथ इदगाम होगा।',
          noteEnglish: 'Heavy Ra in Rabbihim and ghunnah assimilation from Mim Sakin into Min.',
        ),
      ],
    ),

    // Row 7
    Takhti26Part1Row(
      id: 't26_p1_row_7',
      items: <Takhti26Part1Item>[
        Takhti26Part1Item(
          id: 't26_p1_r7_salamun_hiya_hatta_matla_il_fajri',
          arabic: 'سَلٰمٌ هِيَ حَتّٰى مَطْلَعِ الْفَجْرِ ॰',
          hindiReading: 'सलामुन ह़िया ह़त्ता मतलइल् फ़जर',
          englishReading: 'Salamun Hiya Hatta Matla\'il-Fajr',
          appliedRulesHindi: <String>['इज़्हार', 'तशदीद', 'क़लक़ला', 'वक़्फ़'],
          noteHindi: 'सलामुन् के बाद ह़िया में इज़्हार, ह़त्ता में तशदीद, और फ़जर के जीम पर क़लक़ला होगा।',
          noteEnglish: 'Izhar before Hiya, Shadda in Hatta, and qalqalah on Jim in Al-Fajr.',
        ),
      ],
    ),
  ];
}
