class AyatQaydaPart2Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String stopNoteHindi;
  final String stopNoteEnglish;

  const AyatQaydaPart2Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.stopNoteHindi,
    required this.stopNoteEnglish,
  });
}

class AyatKarneKeQaydePart2Data {
  static const String lessonTitleHindi = 'आयत करने के क़ायदे (भाग 2)';
  static const String lessonTitleEnglish = 'Rules of Stopping at Ayah (Part 2)';
  static const String pageNumberLabel = '94';

  static const String ruleSummaryHindi =
      'ठहरते समय दो ज़ेर/दो पेश (तनवीन) को साकिन कर देते हैं, दो ज़बर पर अलिफ़ (ा) की आवाज़ देते हैं, और गोल ता (ة) को हा (ه) की आवाज़ में बदल देते हैं।';

  static const String ruleSummaryEnglish =
      'When stopping, kasratan/dammatan become sakin, fathatan stops with an Alif sound, and round Ta (ة) is pronounced as Ha (ه).';

  // स्क्रीनशॉट (1000197420.jpg / पेज 94) के अनुसार ऊपर से नीचे सभी 5 आयतें
  static const List<AyatQaydaPart2Item> items = <AyatQaydaPart2Item>[
    AyatQaydaPart2Item(
      id: 'p2_a1_qul_huwa_allahu_ahad',
      arabic: 'قُلْ هُوَ اللّٰهُ اَحَدٌ ॰',
      hindiReading: 'क़ुल हुवल्लाहु अह़द',
      englishReading: 'Qul Huwallahu Ahad',
      stopNoteHindi: 'आख़िरी दाल के दो पेश (دٌ) को ठहरने पर साकिन (دْ) पढ़ेंगे।',
      stopNoteEnglish: 'Final Dal with dammatan (دٌ) stops as sakin (دْ).',
    ),
    AyatQaydaPart2Item(
      id: 'p2_a2_inna_maal_usri_yusra',
      arabic: 'اِنَّ مَعَ الْعُسْرِ يُسْرًا ॰',
      hindiReading: 'इन्न मअल उसरि युसरा',
      englishReading: 'Inna Ma\'al-\'Usri Yusra',
      stopNoteHindi: 'आख़िर के दो ज़बर (رًا) पर ठहरने पर अलिफ़ (रा) की तरह खींचकर पढ़ेंगे।',
      stopNoteEnglish: 'Final fathatan with Alif (رًا) is pronounced as long "ra".',
    ),
    AyatQaydaPart2Item(
      id: 'p2_a3_fiha_aynun_jariyah',
      arabic: 'فِيهَا عَيْنٌ جَارِيَةٌ ॰',
      hindiReading: 'फ़ीह़ा ऐनुन् जारियह',
      englishReading: 'Fiha \'Aynun Jariyah',
      stopNoteHindi: 'आख़िरी गोल ता (ةٌ) पर ठहरने पर साकिन "ह" (هْ) की आवाज़ आएगी।',
      stopNoteEnglish: 'Final round Ta (ةٌ) stops as a soft Ha (هْ) sound.',
    ),
    AyatQaydaPart2Item(
      id: 'p2_a4_tusqa_min_aynin_aniyah',
      arabic: 'تُسْقٰى مِنْ عَيْنٍ اٰنِيَةٍ ॰',
      hindiReading: 'तुस्क़ा मिन् ऐनिन् आनियह',
      englishReading: 'Tusqa Min \'Aynin Aniyah',
      stopNoteHindi: 'आख़िरी गोल ता (ةٍ) पर ठहरने पर साकिन "ह" (هْ) की आवाज़ आएगी।',
      stopNoteEnglish: 'Final round Ta (ةٍ) stops as a soft Ha (هْ) sound.',
    ),
    AyatQaydaPart2Item(
      id: 'p2_a5_la_tasmau_fiha_laghiyah',
      arabic: 'لَا تَسْمَعُ فِيهَا لَاغِيَةً ॰',
      hindiReading: 'ला तस्मउ फ़ीह़ा लाग़ियह',
      englishReading: 'La Tasma\'u Fiha Laghiyah',
      stopNoteHindi: 'आख़िरी गोल ता (ةً) पर ठहरने पर साकिन "ह" (هْ) की आवाज़ आएगी।',
      stopNoteEnglish: 'Final round Ta (ةً) stops as a soft Ha (هْ) sound.',
    ),
  ];
}
