class IjrayeQawaidSaktaPart2Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String noteHindi;
  final String noteEnglish;

  const IjrayeQawaidSaktaPart2Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class IjrayeQawaidSaktaPart2Data {
  static const String lessonTitleHindi = 'इजराये कवाएद (सकता व वक़्फ़ — भाग 2)';
  static const String lessonTitleEnglish = 'Ijraye Qawaid (Sakta & Waqf — Part 2)';
  static const String pageNumberLabel = '122';

  static const String ruleSummaryHindi =
      'इन आयतों में क़लक़ला, रा पुर/बारीक, नून साकिन पर इख़फ़ा, नून मुशद्दद पर गुन्ना और वक़्फ़ के चिह्नों के अनुसार तिलावत का अभ्यास करें।';

  static const String ruleSummaryEnglish =
      'Practice recitation across these verses observing qalqalah, heavy/light Ra, Ikhfa on Noon Sakin, ghunnah on Shadda Nun, and stop marks.';

  // स्क्रीनशॉट (1000197458.jpg / पेज 122) के अनुसार सभी 5 पंक्तियाँ
  static const List<IjrayeQawaidSaktaPart2Item> items =
      <IjrayeQawaidSaktaPart2Item>[
    IjrayeQawaidSaktaPart2Item(
      id: 's2_1_shahidna_an_taqulu',
      arabic: 'شَهِدْنَا اَنْ تَقُولُوا ॰',
      hindiReading: 'शह़िदना अन् तक़ूलू',
      englishReading: 'Shahidna An Taqulu',
      noteHindi: 'दाल साकिन पर क़लक़ला और اَنْ के नून साकिन पर इख़फ़ा व गुन्ना करें।',
      noteEnglish: 'Apply qalqalah on sakin Dal and Ikhfa with ghunnah on Noon Sakin in An.',
    ),
    IjrayeQawaidSaktaPart2Item(
      id: 's2_2_irji_i_ila_rabbiki_radiyatan',
      arabic: 'اِرْجِعِي اِلٰى رَبِّكِ رَاضِيَةً',
      hindiReading: 'इरजिई इला रब्बिकि राद़ियतन',
      englishReading: 'Irji\'i Ila Rabbiki Radiyatan',
      noteHindi: 'اِرْجِعِي में रा बारीक, रब्बिकِ में रा पुर और رَاضِيَةً में द़ाद पुर होगा।',
      noteEnglish: 'Light Ra in Irji\'i, heavy Ra in Rabbiki, and heavy Dad in Radiyatan.',
    ),
    IjrayeQawaidSaktaPart2Item(
      id: 's2_3_mardiyyatan',
      arabic: 'مَّرْضِيَّةً ۚ',
      hindiReading: 'मर्द़िय्यतन',
      englishReading: 'Mardiyyatan',
      noteHindi: 'مَّرْضِيَّةً में रा पुर, द़ाद पुर और या पर तशदीद का ध्यान रखें।',
      noteEnglish: 'Heavy Ra and heavy Dad with emphasized Shadda on Ya in Mardiyyatan.',
    ),
    IjrayeQawaidSaktaPart2Item(
      id: 's2_4_fadkhuli_fi_ibadi',
      arabic: 'فَادْخُلِي فِي عِبَادِي ॰',
      hindiReading: 'फ़दख़ुली फ़ी इबादी',
      englishReading: 'Fadkhuli Fi \'Ibadi',
      noteHindi: 'दाल साकिन पर क़लक़ला और ख़ा को पुर पढ़ेंगे।',
      noteEnglish: 'Apply qalqalah on sakin Dal and pronounce Kha heavy.',
    ),
    IjrayeQawaidSaktaPart2Item(
      id: 's2_5_wadkhuli_jannati',
      arabic: 'وَادْخُلِي جَنَّتِي ۚ',
      hindiReading: 'वदख़ुली जन्नती',
      englishReading: 'Wadkhuli Jannati',
      noteHindi: 'दाल साकिन पर क़लक़ला और جَنَّتِي के नून मुशद्दद पर गुन्ना करें।',
      noteEnglish: 'Apply qalqalah on sakin Dal and ghunnah on Shadda Nun in Jannati.',
    ),
  ];
}
