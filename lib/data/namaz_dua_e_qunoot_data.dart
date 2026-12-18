class DuaQunootLineItem {
  final int lineNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const DuaQunootLineItem({
    required this.lineNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazDuaEQunootData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String titleHindi = 'दुआ-ए-क़ुनूत';
  static const String titleEnglish = 'Dua-e-Qunoot (Witr Supplication)';
  static const String pageNumberLabel = '145';

  static const String fullArabic =
      'اَللّٰهُمَّ اِنَّا نَسْتَعِيْنُكَ وَنَسْتَغْفِرُكَ وَنُؤْمِنُ بِكَ وَنَتَوَكَّلُ عَلَيْكَ وَنُثْنِيْ عَلَيْكَ الْخَيْرَ وَنَشْكُرُكَ وَلَا نَكْفُرُكَ وَنَخْلَعُ وَنَتْرُكُ مَنْ يَّفْجُرُكَ ؕ اَللّٰهُمَّ اِيَّاكَ نَعْبُدُ وَلَكَ نُصَلِّيْ وَنَسْجُدُ وَاِلَيْكَ نَسْعٰى وَنَحْفِدُ وَنَرْجُوْ رَحْمَتَكَ وَنَخْشٰى عَذَابَكَ اِنَّ عَذَابَكَ بِالْكُفَّارِ مُلْحِقٌ ؕ';

  static const String fullHindiReading =
      'अल्लाहुम्मा इन्ना नस्तई़नुका वनस्तग़फ़िरुका वनुअ़मिनु बिका वनतवक्कलु अलैका वनुसनी अलैकल ख़ैरा वनशकुरुका वला नकफ़ुरुका वनख़लउ़ वनतरुकु मय यफ़जुरुका, अल्लाहुम्मा इय्याका नअबुदु वलका नुसल्ली वनसजुदु वइलैका नस्आ़ वनह़फ़िदु वनरजू रह़मताका वनख़शा अज़ाबाका इन्ना अज़ाबाका बिलकुफ़्फ़ारि मुलह़िक़';

  static const String fullEnglishReading =
      'Allahumma inna nasta\'inuka wa nastaghfiruka wa nu\'minu bika wa natawakkalu \'alayka wa nuthni \'alaykal-khayra wa nashkuruka wa la nakfuruka wa nakhla\'u wa natruku may-yafjuruk. Allahumma iyyaka na\'budu wa laka nusalli wa nasjudu wa ilayka nas\'a wa nahfidu wa narju rahmataka wa nakhsha \'adhabaka inna \'adhabaka bil-kuffari mulhiq.';

  static const String fullTranslationHindi =
      'तर्जुमा: ऐ अल्लाह! बेशक हम तुझी से मदद माँगते हैं और तुझी से बख़्शिश चाहते हैं, और तुझ पर ईमान रखते हैं और तुझी पर भरोसा करते हैं, और तेरी अच्छी तारीफ़ करते हैं, और तेरा शुक्र अदा करते हैं और तेरी नाशुक्री नहीं करते, और जो तेरी नाफ़रमानी करे हम उससे अलग होते हैं और उसे छोड़ते हैं। ऐ अल्लाह! हम तेरी ही इबादत करते हैं और तेरे ही लिए नमाज़ पढ़ते हैं और सजदा करते हैं, और तेरी ही तरफ़ दौड़ते व खिदमत/इबादत में तेज़ी करते हैं, और तेरी रहमत की उम्मीद रखते हैं और तेरे अज़ाब से डरते हैं; बेशक तेरा अज़ाब काफ़िरों को पहुँचने वाला है।';

  static const String fullTranslationEnglish =
      'Translation: O Allah, indeed we seek Your help and ask Your forgiveness, and we believe in You and place our trust in You, and we praise You in the best manner, and we thank You and are not ungrateful to You, and we disassociate from and leave whoever disobeys You. O Allah, You alone we worship, and for You we pray and prostrate, and toward You we hasten and strive in obedience, and we hope for Your mercy and fear Your punishment; indeed, Your punishment will reach the disbelievers.';

  // स्क्रीनशॉट (1797536490519.jpeg / पेज 145) के अनुसार पंक्तिवार विवरण, उच्चारण व तर्जुमा
  static const List<DuaQunootLineItem> lines = <DuaQunootLineItem>[
    DuaQunootLineItem(
      lineNumber: 1,
      id: 'qunoot_l1_nasta_inuka_wa_nastaghfiruka',
      arabic: 'اَللّٰهُمَّ اِنَّا نَسْتَعِيْنُكَ وَنَسْتَغْفِرُكَ',
      hindiReading: 'अल्लाहुम्मा इन्ना नस्तई़नुका वनस्तग़फ़िरुका',
      englishReading: 'Allahumma inna nasta\'inuka wa nastaghfiruka',
      translationHindi:
          'तर्जुमा: ऐ अल्लाह! बेशक हम तुझी से मदद माँगते हैं और तुझी से बख़्शिश चाहते हैं।',
      translationEnglish:
          'Translation: O Allah, indeed we seek Your help and ask Your forgiveness.',
    ),
    DuaQunootLineItem(
      lineNumber: 2,
      id: 'qunoot_l2_wa_nu_minu_bika_wa_natawakkalu_alayka',
      arabic: 'وَنُؤْمِنُ بِكَ وَنَتَوَكَّلُ عَلَيْكَ',
      hindiReading: 'वनुअ़मिनु बिका वनतवक्कलु अलैका',
      englishReading: 'Wa nu\'minu bika wa natawakkalu \'alayka',
      translationHindi:
          'तर्जुमा: और हम तुझ पर ईमान रखते हैं और तुझी पर भरोसा करते हैं।',
      translationEnglish:
          'Translation: And we believe in You and rely upon You.',
    ),
    DuaQunootLineItem(
      lineNumber: 3,
      id: 'qunoot_l3_wa_nuthni_alaykal_khayra',
      arabic: 'وَنُثْنِيْ عَلَيْكَ الْخَيْرَ',
      hindiReading: 'वनुसनी अलैकल ख़ैरा',
      englishReading: 'Wa nuthni \'alaykal-khayra',
      translationHindi:
          'तर्जुमा: और तेरी अच्छी तारीफ़ बयान करते हैं।',
      translationEnglish:
          'Translation: And we praise You with all good.',
    ),
    DuaQunootLineItem(
      lineNumber: 4,
      id: 'qunoot_l4_wa_nashkuruka_wa_la_nakfuruka_wa_nakhla_u_wa_natruku',
      arabic: 'وَنَشْكُرُكَ وَلَا نَكْفُرُكَ وَنَخْلَعُ وَنَتْرُكُ',
      hindiReading: 'वनशकुरुका वला नकफ़ुरुका वनख़लउ़ वनतरुकु',
      englishReading: 'Wa nashkuruka wa la nakfuruka wa nakhla\'u wa natruku',
      translationHindi:
          'तर्जुमा: और तेरा शुक्र अदा करते हैं और तेरी नाशुक्री नहीं करते, और अलग होते हैं व छोड़ते हैं',
      translationEnglish:
          'Translation: And we thank You and are not ungrateful to You, and we cast off and forsake',
    ),
    DuaQunootLineItem(
      lineNumber: 5,
      id: 'qunoot_l5_man_yafjuruka_allahumma_iyyaka_na_budu',
      arabic: 'مَنْ يَّفْجُرُكَ ؕ اَللّٰهُمَّ اِيَّاكَ نَعْبُدُ',
      hindiReading: 'मय यफ़जुरुका, अल्लाहुम्मा इय्याका नअबुदु',
      englishReading: 'May-yafjuruk. Allahumma iyyaka na\'budu',
      translationHindi:
          'तर्जुमा: उस शख्स को जो तेरी नाफ़रमानी करे। ऐ अल्लाह! हम तेरी ही इबादत करते हैं',
      translationEnglish:
          'Translation: Whoever disobeys You. O Allah, You alone we worship,',
    ),
    DuaQunootLineItem(
      lineNumber: 6,
      id: 'qunoot_l6_wa_laka_nusalli_wa_nasjudu',
      arabic: 'وَلَكَ نُصَلِّيْ وَنَسْجُدُ',
      hindiReading: 'वलका नुसल्ली वनसजुदु',
      englishReading: 'Wa laka nusalli wa nasjudu',
      translationHindi:
          'तर्जुमा: और तेरे ही लिए नमाज़ पढ़ते हैं और सजदा करते हैं',
      translationEnglish:
          'Translation: And for You we pray and prostrate,',
    ),
    DuaQunootLineItem(
      lineNumber: 7,
      id: 'qunoot_l7_wa_ilayka_nas_a_wa_nahfidu_wa_narju_rahmataka',
      arabic: 'وَاِلَيْكَ نَسْعٰى وَنَحْفِدُ وَنَرْجُوْ رَحْمَتَكَ',
      hindiReading: 'वइलैका नस्आ़ वनह़फ़िदु वनरजू रह़मताका',
      englishReading: 'Wa ilayka nas\'a wa nahfidu wa narju rahmataka',
      translationHindi:
          'तर्जुमा: और तेरी ही तरफ़ दौड़ते व तेज़ी से आगे बढ़ते हैं और तेरी रहमत की उम्मीद रखते हैं',
      translationEnglish:
          'Translation: And toward You we hasten and strive, and we hope for Your mercy',
    ),
    DuaQunootLineItem(
      lineNumber: 8,
      id: 'qunoot_l8_wa_nakhsha_adhabaka_inna_adhabaka',
      arabic: 'وَنَخْشٰى عَذَابَكَ اِنَّ عَذَابَكَ',
      hindiReading: 'वनख़शा अज़ाबाका इन्ना अज़ाबाका',
      englishReading: 'Wa nakhsha \'adhabaka inna \'adhabaka',
      translationHindi:
          'तर्जुमा: और तेरे अज़ाब से डरते हैं; बेशक तेरा अज़ाब',
      translationEnglish:
          'Translation: And we fear Your punishment; indeed, Your punishment',
    ),
    DuaQunootLineItem(
      lineNumber: 9,
      id: 'qunoot_l9_bil_kuffari_mulhiq',
      arabic: 'بِالْكُفَّارِ مُلْحِقٌ ؕ',
      hindiReading: 'बिलकुफ़्फ़ारि मुलह़िक़',
      englishReading: 'Bil-kuffari mulhiq.',
      translationHindi:
          'तर्जुमा: काफ़िरों को पहुँचने वाला है।',
      translationEnglish:
          'Translation: Will reach the disbelievers.',
    ),
  ];
}
