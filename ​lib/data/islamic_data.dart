class SurahInfo {
  final String number;
  final String nameArabic;
  final String nameUrduInDevanagari;
  final String nameEnglish;
  final String meaningUrduInDevanagari;
  final String meaningEnglish;

  const SurahInfo({
    required this.number,
    required this.nameArabic,
    required this.nameUrduInDevanagari,
    required this.nameEnglish,
    required this.meaningUrduInDevanagari,
    required this.meaningEnglish,
  });
}

class DuaInfo {
  final String titleUrduInDevanagari;
  final String titleEnglish;
  final String arabicText;
  final String translationUrduInDevanagari;
  final String translationEnglish;

  const DuaInfo({
    required this.titleUrduInDevanagari,
    required this.titleEnglish,
    required this.arabicText,
    required this.translationUrduInDevanagari,
    required this.translationEnglish,
  });
}

class QaidaLesson {
  final String id;
  final String chapterUrduInDevanagari;
  final String chapterEnglish;
  final String arabicSymbol;
  final String nameUrduInDevanagari;
  final String nameEnglish;
  final String guideUrduInDevanagari;
  final String guideEnglish;

  const QaidaLesson({
    required this.id,
    required this.chapterUrduInDevanagari,
    required this.chapterEnglish,
    required this.arabicSymbol,
    required this.nameUrduInDevanagari,
    required this.nameEnglish,
    required this.guideUrduInDevanagari,
    required this.guideEnglish,
  });
}

class TasbeehItem {
  final String arabic;
  final String titleUrduInDevanagari;
  final String titleEnglish;
  final String meaningUrduInDevanagari;
  final String meaningEnglish;
  final int defaultTarget;

  const TasbeehItem({
    required this.arabic,
    required this.titleUrduInDevanagari,
    required this.titleEnglish,
    required this.meaningUrduInDevanagari,
    required this.meaningEnglish,
    required this.defaultTarget,
  });
}

class IslamicData {
  static const List<SurahInfo> surahs = <SurahInfo>[
    SurahInfo(
      number: '1',
      nameArabic: 'الفاتحة',
      nameUrduInDevanagari: 'सूरह अल-फ़ातिहा',
      nameEnglish: 'Surah Al-Fatihah',
      meaningUrduInDevanagari:
          'तर्जुमा: तमाम तारीफ़ें अल्लाह के लिए हैं जो तमाम जहानों का रब है।',
      meaningEnglish: 'All praise is due to Allah, Lord of the worlds.',
    ),
    SurahInfo(
      number: '2',
      nameArabic: 'البقرة',
      nameUrduInDevanagari: 'सूरह अल-बक़रह',
      nameEnglish: 'Surah Al-Baqarah',
      meaningUrduInDevanagari:
          'तर्जुमा: यह क़ुरआन पाक है, इसमें कोई शक नहीं, परहेज़गारों के लिए हिदायत है।',
      meaningEnglish:
          'This is the Book about which there is no doubt, a guidance for those conscious of Allah.',
    ),
    SurahInfo(
      number: '3',
      nameArabic: 'آل عمران',
      nameUrduInDevanagari: 'सूरह आल-इमरान',
      nameEnglish: 'Surah Ali \'Imran',
      meaningUrduInDevanagari:
          'तर्जुमा: अल्लाह के सिवा कोई माबूद नहीं, वह ज़िंदा और सबका थामने वाला है।',
      meaningEnglish:
          'Allah - there is no deity except Him, the Ever-Living, the Sustainer of all existence.',
    ),
    SurahInfo(
      number: '18',
      nameArabic: 'الكهف',
      nameUrduInDevanagari: 'सूरह अल-कहफ़',
      nameEnglish: 'Surah Al-Kahf',
      meaningUrduInDevanagari:
          'तर्जुमा: तमाम तारीफ़ें अल्लाह के लिए हैं जिसने अपने बंदे पर किताब उतारी।',
      meaningEnglish:
          'All praise is due to Allah, who has sent down upon His Servant the Book.',
    ),
    SurahInfo(
      number: '36',
      nameArabic: 'يس',
      nameUrduInDevanagari: 'सूरह यासीन',
      nameEnglish: 'Surah Ya-Sin',
      meaningUrduInDevanagari:
          'तर्जुमा: बेशक क़ुरआन हिकमत वाला है, आप यक़ीनन रसूलों में से हैं।',
      meaningEnglish:
          'By the wise Quran, indeed you are from among the messengers.',
    ),
    SurahInfo(
      number: '67',
      nameArabic: 'الملك',
      nameUrduInDevanagari: 'सूरह अल-मुल्क',
      nameEnglish: 'Surah Al-Mulk',
      meaningUrduInDevanagari:
          'तर्जुमा: बड़ी बरकत वाला है वह जिसके हाथ में बादशाही है और वह हर चीज़ पर क़ादिर है।',
      meaningEnglish:
          'Blessed is He in whose hand is dominion, and He is over all things competent.',
    ),
  ];

  static const List<DuaInfo> duas = <DuaInfo>[
    DuaInfo(
      titleUrduInDevanagari: 'सुब्ह-शाम की तस्बीह व दुआ',
      titleEnglish: 'Morning & Evening Remembrance',
      arabicText: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
      translationUrduInDevanagari:
          'तर्जुमा: अल्लाह पाक है अपनी तारीफ़ के साथ।',
      translationEnglish: 'Glory be to Allah and praise Him.',
    ),
    DuaInfo(
      titleUrduInDevanagari: 'घर में दाख़िल होने की दुआ',
      titleEnglish: 'Entering the Home',
      arabicText: 'بِسْمِ اللَّهِ وَلَجْنَا وَبِسْمِ اللَّهِ خَرَجْنَا',
      translationUrduInDevanagari:
          'तर्जुमा: अल्लाह के नाम से हम दाख़िल हुए और अल्लाह के नाम से निकले।',
      translationEnglish:
          'In the name of Allah we enter and in the name of Allah we leave.',
    ),
    DuaInfo(
      titleUrduInDevanagari: 'दुनिया व आख़िरत की भलाई की दुआ',
      titleEnglish: 'Goodness in Both Worlds',
      arabicText: 'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً',
      translationUrduInDevanagari:
          'तर्जुमा: ऐ हमारे रब! हमें दुनिया में भी भलाई दे और आख़िरत में भी भलाई दे।',
      translationEnglish:
          'Our Lord, give us in this world that which is good and in the Hereafter that which is good.',
    ),
    DuaInfo(
      titleUrduInDevanagari: 'हर नुक़सान से हिफ़ाज़त की दुआ',
      titleEnglish: 'Protection from Harm',
      arabicText: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
      translationUrduInDevanagari:
          'तर्जुमा: मैं अल्लाह के पूरे कलिमात की पनाह मांगता हूँ हर उस चीज़ के शर से जो उसने पैदा की।',
      translationEnglish:
          'I seek refuge in the perfect words of Allah from the evil of what He has created.',
    ),
  ];

  static const List<QaidaLesson> qaidaLessons = <QaidaLesson>[
    QaidaLesson(
      id: 'q1',
      chapterUrduInDevanagari: '1. मख़रज (उच्चारण स्थान)',
      chapterEnglish: '1. Makharij (Articulation)',
      arabicSymbol: 'ء • هـ • ع • ح • غ • خ',
      nameUrduInDevanagari: 'हुरूफ़े हल्क़ी (गले/हल्क़ से निकलने वाले अक्षर)',
      nameEnglish: 'Throat Letters (Halqi)',
      guideUrduInDevanagari:
          'हल्क़ के निचले, बीच और ऊपरी हिस्से से साफ़ आवाज़ निकालें; खींचें नहीं।',
      guideEnglish:
          'Pronounce clearly from lower, middle, and upper throat without stretching.',
    ),
    QaidaLesson(
      id: 'q2',
      chapterUrduInDevanagari: '2. मुफ़्रदात (अलिफ़-बा)',
      chapterEnglish: '2. Mufradat (Arabic Letters)',
      arabicSymbol: 'ا • ب • ت • ث • ج • ح • خ',
      nameUrduInDevanagari: 'अलिफ़, बा, ता, सा, जीम, हा, ख़ा',
      nameEnglish: 'Alif, Ba, Ta, Tha, Jim, Ha, Kha',
      guideUrduInDevanagari:
          'हर हर्फ़ को अलग-अलग पहचानें; ख़ा, सा, जीम के नुक़्तों का ख़याल रखें।',
      guideEnglish:
          'Identify each letter distinctly and pay attention to dots and heavy sounds.',
    ),
    QaidaLesson(
      id: 'q3',
      chapterUrduInDevanagari: '3. हराकात (ज़बर, ज़ेर, पेश)',
      chapterEnglish: '3. Harakat (Vowels)',
      arabicSymbol: 'بَ • بِ • بُ',
      nameUrduInDevanagari: 'ज़बर (ऊपर), ज़ेर (नीचे), पेश (गोल निशान)',
      nameEnglish: 'Fatha (Above), Kasra (Below), Damma (Loop)',
      guideUrduInDevanagari:
          'हराकात को जल्दी और बिना खींचे पढ़ें—बَ (बा-ज़बर), بِ (बा-ज़ेर), बु (बा-पेश)।',
      guideEnglish:
          'Read vowels briskly without lengthening: ba, bi, bu.',
    ),
    QaidaLesson(
      id: 'q4',
      chapterUrduInDevanagari: '4. तनवीन (दो ज़बर, दो ज़ेर, दो पेश)',
      chapterEnglish: '4. Tanween (Double Vowels)',
      arabicSymbol: 'بً • بٍ • بٌ',
      nameUrduInDevanagari: 'दो ज़बर, दो ज़ेर, दो पेश (आख़िर में नून की आवाज़)',
      nameEnglish: 'Double Fatha, Kasra, Damma (End with noon sound)',
      guideUrduInDevanagari:
          'आख़िर में हल्की नून की आवाज़ आती है, लेकिन नाक में बेवजह न खींचें।',
      guideEnglish:
          'Ends with a light noon sound without nasal exaggeration.',
    ),
    QaidaLesson(
      id: 'q5',
      chapterUrduInDevanagari: '5. तशदीद (शद्दा)',
      chapterEnglish: '5. Tashdeed (Gemination)',
      arabicSymbol: 'رَبَّ • اللَّه',
      nameUrduInDevanagari: 'तशदीद वाले हर्फ़ को दो बार मिलाकर पढ़ना',
      nameEnglish: 'Doubled Letter Pronunciation',
      guideUrduInDevanagari:
          'जिस हर्फ़ पर तशदीद हो, उसे पिछले हर्फ़ से मिलाकर ज़ोर से पढ़ें।',
      guideEnglish:
          'Connect with the preceding letter and stress the doubled letter.',
    ),
  ];

  static const List<TasbeehItem> tasbeehItems = <TasbeehItem>[
    TasbeehItem(
      arabic: 'سُبْحَانَ اللَّهِ',
      titleUrduInDevanagari: 'सुब्हानल्लाह',
      titleEnglish: 'SubhanAllah',
      meaningUrduInDevanagari: 'अल्लाह पाक है हर ऐब से।',
      meaningEnglish: 'Glory be to Allah.',
      defaultTarget: 33,
    ),
    TasbeehItem(
      arabic: 'الْحَمْدُ لِلَّهِ',
      titleUrduInDevanagari: 'अल्हम्दुलिल्लाह',
      titleEnglish: 'Alhamdulillah',
      meaningUrduInDevanagari: 'तमाम तारीफ़ अल्लाह के लिए है।',
      meaningEnglish: 'All praise is due to Allah.',
      defaultTarget: 33,
    ),
    TasbeehItem(
      arabic: 'اللَّهُ أَكْبَرُ',
      titleUrduInDevanagari: 'अल्लाहु अकबर',
      titleEnglish: 'Allahu Akbar',
      meaningUrduInDevanagari: 'अल्लाह सबसे बड़ा है।',
      meaningEnglish: 'Allah is the Greatest.',
      defaultTarget: 34,
    ),
  ];
}
