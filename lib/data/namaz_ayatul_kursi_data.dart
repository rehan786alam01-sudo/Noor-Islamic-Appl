class AyatulKursiLineItem {
  final int lineNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const AyatulKursiLineItem({
    required this.lineNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazAyatulKursiData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String titleHindi = 'आयतुल कुर्सी';
  static const String titleEnglish = 'Ayatul Kursi (The Verse of the Throne)';
  static const String pageNumberLabel = '139';
  static const String quranReference = 'Surah Al-Baqarah (2:255)';

  // स्क्रीनशॉट (पेज 139) के अनुसार पंक्तिवार विवरण, उच्चारण व तर्जुमा
  static const List<AyatulKursiLineItem> lines = <AyatulKursiLineItem>[
    AyatulKursiLineItem(
      lineNumber: 1,
      id: 'kursi_l1_allahu_la_ilaha_illa_huwal_hayyul_qayyum',
      arabic: 'اَللّٰهُ لَآ اِلٰهَ اِلَّا هُوَ ۚ الْحَيُّ الْقَيُّوْمُ ۚ',
      hindiReading: 'अल्लाहु ला इलाहा इल्ला हुव, अलह़य्युल क़य्यूम',
      englishReading: 'Allahu la ilaha illa huwal-hayyul-qayyum',
      translationHindi:
          'तर्जुमा: अल्लाह वह है जिसके सिवा कोई माबूद (इबादत के लायक) नहीं, वह ज़िंदा है और सबका थामने वाला (क़ायम रखने वाला) है।',
      translationEnglish:
          'Translation: Allah—there is no deity except Him, the Ever-Living, the Sustainer of [all] existence.',
    ),
    AyatulKursiLineItem(
      lineNumber: 2,
      id: 'kursi_l2_la_takhudhuhu_sinatun_wa_la_nawm',
      arabic: 'لَا تَأْخُذُهٗ سِنَةٌ وَّلَا نَوْمٌ ؕ',
      hindiReading: 'ला ताख़ुज़ुहू सिनतुंव वला नौम',
      englishReading: 'La ta\'khudhuhu sinatun wa la nawm',
      translationHindi:
          'तर्जुमा: उसे न ऊँघ आती है और न नींद।',
      translationEnglish:
          'Translation: Neither drowsiness overtakes Him nor sleep.',
    ),
    AyatulKursiLineItem(
      lineNumber: 3,
      id: 'kursi_l3_lahu_ma_fis_samawati_wa_ma_fil_ard',
      arabic: 'لَهٗ مَا فِي السَّمٰوٰتِ وَمَا فِي الْاَرْضِ ؕ',
      hindiReading: 'लहू मा फ़िस समावाति वमा फ़िल अर्द़',
      englishReading: 'Lahu ma fis-samawati wa ma fil-ard',
      translationHindi:
          'तर्जुमा: उसी का है जो कुछ आसमानों में है और जो कुछ ज़मीन में है।',
      translationEnglish:
          'Translation: To Him belongs whatever is in the heavens and whatever is on the earth.',
    ),
    AyatulKursiLineItem(
      lineNumber: 4,
      id: 'kursi_l4_man_dhalladhi_yashfau_indahu_illa_bi_idhnih',
      arabic: 'مَنْ ذَا الَّذِيْ يَشْفَعُ عِنْدَهٗٓ اِلَّا بِاِذْنِهٖ ؕ',
      hindiReading: 'मन ज़ल्लज़ी यशफ़ऊ इन्दहू इल्ला बिइज़निह',
      englishReading: 'Man dhalladhi yashfa\'u \'indahu illa bi-idhnih',
      translationHindi:
          'तर्जुमा: कौन है जो उसके पास उसकी इजाज़त के बग़ैर सिफ़ारिश कर सके?',
      translationEnglish:
          'Translation: Who is it that can intercede with Him except by His permission?',
    ),
    AyatulKursiLineItem(
      lineNumber: 5,
      id: 'kursi_l5_ya_alamu_ma_bayna_aydihim_wa_ma_khalfahum',
      arabic: 'يَعْلَمُ مَا بَيْنَ اَيْدِيْهِمْ وَمَا خَلْفَهُمْ ۚ',
      hindiReading: 'यअलमु मा बैना ऐदीह़िम वमा ख़लफ़ह़ुम',
      englishReading: 'Ya\'lamu ma bayna aydihim wa ma khalfahum',
      translationHindi:
          'तर्जुमा: वह जानता है जो कुछ लोगों के सामने है और जो कुछ उनके पीछे है।',
      translationEnglish:
          'Translation: He knows what is [presently] before them and what will be after them,',
    ),
    AyatulKursiLineItem(
      lineNumber: 6,
      id: 'kursi_l6_wa_la_yuhituna_bi_shay_in_min_ilmihi_illa_bi_ma_sha',
      arabic: 'وَلَا يُحِيْطُوْنَ بِشَيْءٍ مِّنْ عِلْمِهٖٓ اِلَّا بِمَا شَاۤءَ ۚ',
      hindiReading: 'वला युह़ीतूना बिशैइम मिन इल्मिह़ी इल्ला बिमा शाअ',
      englishReading: 'Wa la yuhituna bi-shay\'in min \'ilmihi illa bi-ma sha\'',
      translationHindi:
          'तर्जुमा: और वे उसके इल्म में से किसी चीज़ का एहाता नहीं कर सकते मगर जितना वह चाहे।',
      translationEnglish:
          'Translation: And they encompass not a thing of His knowledge except for what He wills.',
    ),
    AyatulKursiLineItem(
      lineNumber: 7,
      id: 'kursi_l7_wasi_a_kursiyyuhus_samawati_wal_ard',
      arabic: 'وَسِعَ كُرْسِيُّهُ السَّمٰوٰتِ وَالْاَرْضَ ۚ',
      hindiReading: 'वसिअ कुर्सीयुहुस समावाति वल अर्द़',
      englishReading: 'Wasi\'a kursiyyuhus-samawati wal-ard',
      translationHindi:
          'तर्जुमा: उसकी कुर्सी ने आसमानों और ज़मीन को घेर रखा है।',
      translationEnglish:
          'Translation: His Kursi extends over the heavens and the earth,',
    ),
    AyatulKursiLineItem(
      lineNumber: 8,
      id: 'kursi_l8_wa_la_ya_uduhu_hifzuhuma_wa_huwal_aliyyul_azim',
      arabic: 'وَلَا يَـؤُوْدُهٗ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيْمُ ۝',
      hindiReading: 'वला यऊदुहू ह़िफ़ज़ुहुमा वहुवल अलिय्युल अज़ीम',
      englishReading: 'Wa la ya\'uduhu hifdhuhuma wa huwal-\'aliyyul-\'azim',
      translationHindi:
          'तर्जुमा: और उन दोनों (आसमान व ज़मीन) की हिफ़ाज़त उस पर भारी नहीं पड़ती, और वह बुलंद व अज़ीम है।',
      translationEnglish:
          'Translation: And their preservation tires Him not. And He is the Most High, the Most Great.',
    ),
  ];
}
