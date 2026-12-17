class AttahiyatSegmentItem {
  final int order;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const AttahiyatSegmentItem({
    required this.order,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazAttahiyatData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String titleHindi = 'तशहदुद या अत्तहीयात';
  static const String titleEnglish = 'Tashahhud or Attahiyat';
  static const String pageNumberLabel = '142';

  static const String fullArabic =
      'اَلتَّحِيَّاتُ لِلّٰهِ وَالصَّلَوٰتُ وَالطَّيِّبَاتُ ۚ اَلسَّلَامُ عَلَيْكَ اَيُّهَا النَّبِيُّ وَرَحْمَةُ اللّٰهِ وَبَرَكَاتُهٗ ۚ اَلسَّلَامُ عَلَيْنَا وَعَلٰى عِبَادِ اللّٰهِ الصَّالِحِيْنَ ۚ اَشْهَدُ اَنْ لَّا اِلٰهَ اِلَّا اللّٰهُ وَاَشْهَدُ اَنَّ مُحَمَّدًا عَبْدُهٗ وَرَسُوْلُهٗ ॰';

  static const String fullHindiReading =
      'अत्तह़िय्यातु लिल्लाहि वस सलावातु वत तय्यिबातु, अस्सलामु अलैका अय्युहन नबिय्यु वरह़मतुल्लाहि वबरकातुहू, अस्सलामु अलैना वअला इबादिल्लाहिस सालिह़ीन, अश-हदु अल्ला इलाहा इल्लल्लाहु वअश-हदु अन्ना मुहम्मदन अब्दुहू वरसूलुहू';

  static const String fullEnglishReading =
      'At-tahiyyatu lillahi was-salawatu wat-tayyibat. As-salamu \'alayka ayyuhan-nabiyyu wa rahmatullahi wa barakatuh. As-salamu \'alayna wa \'ala \'ibadillahis-salihin. Ash-hadu alla ilaha illallahu wa ash-hadu anna Muhammadan \'abduhu wa rasuluh.';

  static const String fullTranslationHindi =
      'तर्जुमा: तमाम ज़बानी इबादतें अल्लाह के लिए हैं, और तमाम बदन व माल की इबादतें भी उसी के लिए हैं। ऐ नबी! आप पर सलामती हो और अल्लाह की रहमत और उसकी बरकतें नाज़िल हों। हम पर और अल्लाह के नेक बंदों पर सलामती हो। मैं गवाही देता हूँ कि अल्लाह के सिवा कोई माबूद नहीं, और मैं गवाही देता हूँ कि (हज़रत) मुहम्मद सलल्लाहो अलैहि वसल्लम उसके बंदे और उसके रसूल हैं।';

  static const String fullTranslationEnglish =
      'Translation: All verbal greetings, physical and financial acts of worship, and pure words belong to Allah. Peace be upon you, O Prophet, and the mercy of Allah and His blessings. Peace be upon us and upon the righteous servants of Allah. I bear witness that there is no deity worthy of worship except Allah, and I bear witness that Muhammad (peace and blessings be upon him) is His servant and His Messenger.';

  // स्क्रीनशॉट (1797536069386.jpeg / पेज 142) के अनुसार हिस्सों में विभाजित डेटा
  static const List<AttahiyatSegmentItem> segments = <AttahiyatSegmentItem>[
    AttahiyatSegmentItem(
      order: 1,
      id: 'attahiyat_s1_tahiyyat',
      arabic: 'اَلتَّحِيَّاتُ لِلّٰهِ وَالصَّلَوٰتُ وَالطَّيِّبَاتُ ۚ',
      hindiReading: 'अत्तह़िय्यातु लिल्लाहि वस सलावातु वत तय्यिबातु',
      englishReading: 'At-tahiyyatu lillahi was-salawatu wat-tayyibat',
      translationHindi:
          'तर्जुमा: तमाम ज़बानी इबादतें अल्लाह के लिए हैं, और तमाम नमाज़ें व इबादतें और पाकीज़ा बातें उसी के लिए हैं।',
      translationEnglish:
          'Translation: All verbal greetings, prayers, and pure acts of worship belong to Allah.',
    ),
    AttahiyatSegmentItem(
      order: 2,
      id: 'attahiyat_s2_salam_nabi',
      arabic: 'اَلسَّلَامُ عَلَيْكَ اَيُّهَا النَّبِيُّ وَرَحْمَةُ اللّٰهِ وَبَرَكَاتُهٗ ۚ',
      hindiReading: 'अस्सलामु अलैका अय्युहन नबिय्यु वरह़मतुल्लाहि वबरकातुहू',
      englishReading: 'As-salamu \'alayka ayyuhan-nabiyyu wa rahmatullahi wa barakatuh',
      translationHindi:
          'तर्जुमा: ऐ नबी! आप पर सलामती हो और अल्लाह की रहमत और उसकी बरकतें हों।',
      translationEnglish:
          'Translation: Peace be upon you, O Prophet, and the mercy of Allah and His blessings.',
    ),
    AttahiyatSegmentItem(
      order: 3,
      id: 'attahiyat_s3_salam_ibad',
      arabic: 'اَلسَّلَامُ عَلَيْنَا وَعَلٰى عِبَادِ اللّٰهِ الصَّالِحِيْنَ ۚ',
      hindiReading: 'अस्सलामु अलैना वअला इबादिल्लाहिस सालिह़ीन',
      englishReading: 'As-salamu \'alayna wa \'ala \'ibadillahis-salihin',
      translationHindi:
          'तर्जुमा: हम पर और अल्लाह के नेक बंदों पर सलामती हो।',
      translationEnglish:
          'Translation: Peace be upon us and upon the righteous servants of Allah.',
    ),
    AttahiyatSegmentItem(
      order: 4,
      id: 'attahiyat_s4_shahadat',
      arabic: 'اَشْهَدُ اَنْ لَّا اِلٰهَ اِلَّا اللّٰهُ وَاَشْهَدُ اَنَّ مُحَمَّدًا عَبْدُهٗ وَرَسُوْلُهٗ ॰',
      hindiReading: 'अश-हदु अल्ला इलाहा इल्लल्लाहु वअश-हदु अन्ना मुहम्मदन अब्दुहू वरसूलुहू',
      englishReading: 'Ash-hadu alla ilaha illallahu wa ash-hadu anna Muhammadan \'abduhu wa rasuluh',
      translationHindi:
          'तर्जुमा: मैं गवाही देता हूँ कि अल्लाह के सिवा कोई माबूद नहीं, और मैं गवाही देता हूँ कि मुहम्मद सलल्लाहो अलैहि वसल्लम उसके बंदे और उसके रसूल हैं।',
      translationEnglish:
          'Translation: I bear witness that there is no deity worthy of worship except Allah, and I bear witness that Muhammad (peace and blessings be upon him) is His servant and His Messenger.',
    ),
  ];
}
