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
      number: '92',
      nameArabic: 'الليل',
      nameUrduInDevanagari: 'सूरह अल-लैल (वल्लैलि इज़ा यग़शा)',
      nameEnglish: 'Surah Al-Layl',
      meaningUrduInDevanagari:
          'तर्जुमा: क़सम है रात की जब वह छा जाए, और दिन की जब वह चमक उठे।',
      meaningEnglish:
          'By the night when it covers, and by the day when it appears.',
    ),
    SurahInfo(
      number: '93',
      nameArabic: 'الضحى',
      nameUrduInDevanagari: 'सूरह अद-दुहा',
      nameEnglish: 'Surah Ad-Duhaa',
      meaningUrduInDevanagari:
          'तर्जुमा: क़सम है चाश्त (सुबह की रोशनी) की, और रात की जब वह थम जाए।',
      meaningEnglish:
          'By the morning brightness, and by the night when it covers with darkness.',
    ),
    SurahInfo(
      number: '94',
      nameArabic: 'الشرح',
      nameUrduInDevanagari: 'सूरह अल-इंशिराह (अलम नशरह)',
      nameEnglish: 'Surah Ash-Sharh',
      meaningUrduInDevanagari:
          'तर्जुमा: बेशक हर तंगी के साथ आसानी है।',
      meaningEnglish: 'Indeed, with hardship comes ease.',
    ),
    SurahInfo(
      number: '95',
      nameArabic: 'التين',
      nameUrduInDevanagari: 'सूरह अत-तीन',
      nameEnglish: 'Surah At-Tin',
      meaningUrduInDevanagari:
          'तर्जुमा: यक़ीनन हमने इंसान को बेहतरीन सांचे में पैदा किया।',
      meaningEnglish:
          'We have certainly created man in the best of stature.',
    ),
    SurahInfo(
      number: '96',
      nameArabic: 'العلق',
      nameUrduInDevanagari: 'सूरह अल-अलक़ (इक़रा)',
      nameEnglish: 'Surah Al-Alaq',
      meaningUrduInDevanagari:
          'तर्जुमा: पढ़ो अपने रब के नाम से जिसने पैदा किया।',
      meaningEnglish: 'Recite in the name of your Lord who created.',
    ),
    SurahInfo(
      number: '97',
      nameArabic: 'القدر',
      nameUrduInDevanagari: 'सूरह अल-क़द्र (इन्ना अंज़ल्नाह)',
      nameEnglish: 'Surah Al-Qadr',
      meaningUrduInDevanagari:
          'तर्जुमा: बेशक हमने इस क़ुरआन को शब-ए-क़द्र में उतारा।',
      meaningEnglish:
          'Indeed, We sent the Quran down during the Night of Decree.',
    ),
    SurahInfo(
      number: '98',
      nameArabic: 'البينة',
      nameUrduInDevanagari: 'सूरह अल-बय्यिनह',
      nameEnglish: 'Surah Al-Bayyinah',
      meaningUrduInDevanagari:
          'तर्जुमा: उन्हें सिर्फ़ यही हुक्म दिया गया था कि अल्लाह की इबादत खालिस नियत से करें।',
      meaningEnglish:
          'They were only commanded to worship Allah, being sincere to Him in religion.',
    ),
    SurahInfo(
      number: '99',
      nameArabic: 'الزلزلة',
      nameUrduInDevanagari: 'सूरह अज़-ज़लज़लह',
      nameEnglish: 'Surah Az-Zalzalah',
      meaningUrduInDevanagari:
          'तर्जुमा: तो जो ज़रा बराबर भी नेकी करेगा, वह उसे देख लेगा।',
      meaningEnglish:
          'So whoever does an atom\'s weight of good will see it.',
    ),
    SurahInfo(
      number: '100',
      nameArabic: 'العاديات',
      nameUrduInDevanagari: 'सूरह अल-आदियात',
      nameEnglish: 'Surah Al-Adiyat',
      meaningUrduInDevanagari:
          'तर्जुमा: बेशक इंसान अपने रब का बड़ा नाशुक्रा है।',
      meaningEnglish: 'Indeed, mankind, to his Lord, is ungrateful.',
    ),
    SurahInfo(
      number: '101',
      nameArabic: 'القارعة',
      nameUrduInDevanagari: 'सूरह अल-क़ारिअह',
      nameEnglish: 'Surah Al-Qari\'ah',
      meaningUrduInDevanagari:
          'तर्जुमा: तो जिसके नेकियों के पलड़े भारी होंगे, वह पसंदीदा ऐश में होगा।',
      meaningEnglish:
          'Then as for one whose scales are heavy with good deeds, he will be in a pleasant life.',
    ),
    SurahInfo(
      number: '102',
      nameArabic: 'التكاثر',
      nameUrduInDevanagari: 'सूरह अत-तकासुर',
      nameEnglish: 'Surah At-Takathur',
      meaningUrduInDevanagari:
          'तर्जुमा: ज़्यादती की चाहत ने तुम्हें ग़फ़लत में डाल दिया।',
      meaningEnglish: 'Competition in worldly increase diverts you.',
    ),
    SurahInfo(
      number: '103',
      nameArabic: 'العصر',
      nameUrduInDevanagari: 'सूरह अल-अस्र',
      nameEnglish: 'Surah Al-Asr',
      meaningUrduInDevanagari:
          'तर्जुमा: ज़माने की क़सम! बेशक इंसान ख़सारे (नुक़सान) में है।',
      meaningEnglish: 'By time, indeed mankind is in loss.',
    ),
    SurahInfo(
      number: '104',
      nameArabic: 'الهمزة',
      nameUrduInDevanagari: 'सूरह अल-हुमज़ह',
      nameEnglish: 'Surah Al-Humazah',
      meaningUrduInDevanagari:
          'तर्जुमा: तबाही है हर ताना देने वाले और ऐब निकालने वाले के लिए।',
      meaningEnglish: 'Woe to every scorner and mocker.',
    ),
    SurahInfo(
      number: '105',
      nameArabic: 'الفيل',
      nameUrduInDevanagari: 'सूरह अल-फ़ील',
      nameEnglish: 'Surah Al-Fil',
      meaningUrduInDevanagari:
          'तर्जुमा: क्या तुमने नहीं देखा कि तुम्हारे रब ने हाथी वालों के साथ क्या किया?',
      meaningEnglish:
          'Have you not considered how your Lord dealt with the companions of the elephant?',
    ),
    SurahInfo(
      number: '106',
      nameArabic: 'قريش',
      nameUrduInDevanagari: 'सूरह क़ुरैश',
      nameEnglish: 'Surah Quraysh',
      meaningUrduInDevanagari:
          'तर्जुमा: तो उन्हें इस घर (काबा) के रब की इबादत करनी चाहिए।',
      meaningEnglish: 'Let them worship the Lord of this House.',
    ),
    SurahInfo(
      number: '107',
      nameArabic: 'الماعون',
      nameUrduInDevanagari: 'सूरह अल-माऊन',
      nameEnglish: 'Surah Al-Ma\'un',
      meaningUrduInDevanagari:
          'तर्जुमा: फिर तबाही है उन नमाज़ियों के लिए जो अपनी नमाज़ से ग़ाफ़िल हैं।',
      meaningEnglish: 'So woe to those who pray but are heedless of their prayer.',
    ),
    SurahInfo(
      number: '108',
      nameArabic: 'الكوثر',
      nameUrduInDevanagari: 'सूरह अल-कौसर',
      nameEnglish: 'Surah Al-Kawthar',
      meaningUrduInDevanagari:
          'तर्जुमा: बेशक हमने आपको कौसर अता किया, तो अपने रब के लिए नमाज़ पढ़ें और क़ुर्बानी करें।',
      meaningEnglish:
          'Indeed, We have granted you Al-Kawthar. So pray to your Lord and sacrifice.',
    ),
    SurahInfo(
      number: '109',
      nameArabic: 'الكافرون',
      nameUrduInDevanagari: 'सूरह अल-काफ़िरून',
      nameEnglish: 'Surah Al-Kafirun',
      meaningUrduInDevanagari:
          'तर्जुमा: तुम्हारे लिए तुम्हारा दीन और मेरे लिए मेरा दीन।',
      meaningEnglish: 'For you is your religion, and for me is my religion.',
    ),
    SurahInfo(
      number: '110',
      nameArabic: 'النصر',
      nameUrduInDevanagari: 'सूरह अन-नस्र',
      nameEnglish: 'Surah An-Nasr',
      meaningUrduInDevanagari:
          'तर्जुमा: जब अल्लाह की मदद और फ़तह आ जाए तो अपने रब की हम्द व तस्बीह करें।',
      meaningEnglish:
          'When the victory of Allah has come and the conquest, then exalt Him with praise.',
    ),
    SurahInfo(
      number: '111',
      nameArabic: 'المسد',
      nameUrduInDevanagari: 'सूरह अल-मसद (लहब)',
      nameEnglish: 'Surah Al-Masad',
      meaningUrduInDevanagari:
          'तर्जुमा: टूट जाएं अबू लहब के दोनों हाथ और वह बर्बाद हो जाए।',
      meaningEnglish: 'May the hands of Abu Lahab be ruined, and ruined is he.',
    ),
    SurahInfo(
      number: '112',
      nameArabic: 'الإخلاص',
      nameUrduInDevanagari: 'सूरह अल-इख़लास',
      nameEnglish: 'Surah Al-Ikhlas',
      meaningUrduInDevanagari:
          'तर्जुमा: कह दो कि वह अल्लाह एक है, अल्लाह बेनियाज़ है।',
      meaningEnglish: 'Say, He is Allah, who is One. Allah, the Eternal Refuge.',
    ),
    SurahInfo(
      number: '113',
      nameArabic: 'الفلق',
      nameUrduInDevanagari: 'सूरह अल-फ़लक़',
      nameEnglish: 'Surah Al-Falaq',
      meaningUrduInDevanagari:
          'तर्जुमा: कह दो मैं सुबह के रब की पनाह माँगता हूँ।',
      meaningEnglish: 'Say, I seek refuge in the Lord of daybreak.',
    ),
    SurahInfo(
      number: '114',
      nameArabic: 'الناس',
      nameUrduInDevanagari: 'सूरह अन-नास',
      nameEnglish: 'Surah An-Nas',
      meaningUrduInDevanagari:
          'तर्जुमा: कह दो मैं लोगों के रब की पनाह माँगता हूँ।',
      meaningEnglish: 'Say, I seek refuge in the Lord of mankind.',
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
