class NamazDuaLineItem {
  final int lineNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const NamazDuaLineItem({
    required this.lineNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazDuaSalamData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String duaTitleHindi = 'दुआ';
  static const String duaTitleEnglish = 'Dua (Supplication After Durood)';
  static const String salamTitleHindi = 'सलाम';
  static const String salamTitleEnglish = 'Salam (Concluding Salah)';
  static const String pageNumberLabel = '144';

  // पूरी दुआ
  static const String fullDuaArabic =
      'اَللّٰهُمَّ اِنِّيْ ظَلَمْتُ نَفْسِيْ ظُلْمًا كَثِيْرًا وَلَا يَغْفِرُ الذُّنُوْبَ اِلَّا اَنْتَ فَاغْفِرْ لِيْ مَغْفِرَةً مِّنْ عِنْدِكَ وَارْحَمْنِيْ اِنَّكَ اَنْتَ الْغَفُوْرُ الرَّحِيْمُ ॰';

  static const String fullDuaHindiReading =
      'अल्लाहुम्मा इन्नी ज़लम्तु नफ़सी ज़ुल्मन कसीरंव वला यग़फ़िरुज़ ज़ुनूबा इल्ला अन्ता फ़ाग़फ़िर ली मग़फ़िरतम मिन इन्दिका वरह़मनी इन्नका अन्तल ग़फ़ूरुर्रह़ीम';

  static const String fullDuaEnglishReading =
      'Allahumma inni dhalamtu nafsi dhulman kathiran wa la yaghfirudh-dhunuba illa anta faghfir li maghfiratan min \'indika warhamni innaka antal-ghafurur-rahim';

  static const String fullDuaTranslationHindi =
      'तर्जुमा: ऐ अल्लाह! बेशक मैंने अपनी जान पर बहुत ज़ुल्म किया है, और तेरे सिवा गुनाहों को कोई नहीं बख़्शता, सो तू अपनी तरफ़ से मेरी मग़फ़िरत (बख़्शिश) फ़रमा दे और मुझ पर रहम फ़रमा; बेशक तू ही बहुत बख़्शने वाला, निहायत मेहरबान है।';

  static const String fullDuaTranslationEnglish =
      'Translation: O Allah, indeed I have wronged myself greatly, and none forgives sins except You. So forgive me with forgiveness from Yourself and have mercy upon me. Indeed, You are the Most Forgiving, the Most Merciful.';

  // स्क्रीनशॉट (1797536392901.jpeg / पेज 144) के अनुसार दुआ की पंक्तिवार सूची
  static const List<NamazDuaLineItem> duaLines = <NamazDuaLineItem>[
    NamazDuaLineItem(
      lineNumber: 1,
      id: 'dua_p144_l1_dhalamtu_nafsi',
      arabic: 'اَللّٰهُمَّ اِنِّيْ ظَلَمْتُ نَفْسِيْ ظُلْمًا كَثِيْرًا',
      hindiReading: 'अल्लाहुम्मा इन्नी ज़लम्तु नफ़सी ज़ुल्मन कसीरा',
      englishReading: 'Allahumma inni dhalamtu nafsi dhulman kathira',
      translationHindi:
          'तर्जुमा: ऐ अल्लाह! बेशक मैंने अपनी जान पर बहुत ज़ुल्म किया है।',
      translationEnglish:
          'Translation: O Allah, indeed I have wronged myself greatly.',
    ),
    NamazDuaLineItem(
      lineNumber: 2,
      id: 'dua_p144_l2_wa_la_yaghfirudh_dhunuba',
      arabic: 'وَلَا يَغْفِرُ الذُّنُوْبَ اِلَّا اَنْتَ فَاغْفِرْ لِيْ',
      hindiReading: 'वला यग़फ़िरुज़ ज़ुनूबा इल्ला अन्ता फ़ाग़फ़िर ली',
      englishReading: 'Wa la yaghfirudh-dhunuba illa anta faghfir li',
      translationHindi:
          'तर्जुमा: और तेरे सिवा गुनाहों को कोई बख़्शने वाला नहीं, सो तू मुझे बख़्श दे।',
      translationEnglish:
          'Translation: And none forgives sins except You, so forgive me.',
    ),
    NamazDuaLineItem(
      lineNumber: 3,
      id: 'dua_p144_l3_maghfiratan_min_indika_warhamni',
      arabic: 'مَغْفِرَةً مِّنْ عِنْدِكَ وَارْحَمْنِيْ اِنَّكَ',
      hindiReading: 'मग़फ़िरतम मिन इन्दिका वरह़मनी इन्नका',
      englishReading: 'Maghfiratan min \'indika warhamni innaka',
      translationHindi:
          'तर्जुमा: अपनी तरफ़ से बख़्शिश दे और मुझ पर रहम फ़रमा; बेशक तू',
      translationEnglish:
          'Translation: Forgiveness from Yourself and have mercy upon me; indeed You',
    ),
    NamazDuaLineItem(
      lineNumber: 4,
      id: 'dua_p144_l4_antal_ghafurur_rahim',
      arabic: 'اَنْتَ الْغَفُوْرُ الرَّحِيْمُ ॰',
      hindiReading: 'अन्तल ग़फ़ूरुर्रह़ीम',
      englishReading: 'Antal-ghafurur-rahim',
      translationHindi:
          'तर्जुमा: ही बड़ा बख़्शने वाला, निहायत मेहरबान है।',
      translationEnglish:
          'Translation: Are the Most Forgiving, the Most Merciful.',
    ),
  ];

  // सलाम (नमाज़ समाप्त करने का सलाम)
  static const String salamId = 'namaz_salam_assalamu_alaykum_wa_rahmatullah';
  static const String salamArabic = 'اَلسَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللّٰهِ ॰';
  static const String salamHindiReading = 'अस्सलामु अलैकुम वरह़मतुल्लाह';
  static const String salamEnglishReading = 'As-salamu \'alaykum wa rahmatullah';
  static const String salamTranslationHindi =
      'तर्जुमा: तुम पर सलामती हो और अल्लाह की रहमत हो।';
  static const String salamTranslationEnglish =
      'Translation: Peace be upon you and the mercy of Allah.';
}
