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
          'तर्जुमा: तमाम तारीफ़ें अल्लाह के लिए हैं जो तमाम जहानों का रब है, रहमान व रहीम है और सीधे रास्ते की हिदायत देता है।',
      meaningEnglish:
          'Summary: Praise belongs to Allah, Lord of all worlds, Most Merciful, and guide to the straight path.',
    ),
    SurahInfo(
      number: '2A',
      nameArabic: 'آية الكرسي',
      nameUrduInDevanagari: 'सूरह अल-बक़रह — आयतुल कुर्सी (सार)',
      nameEnglish: 'Surah Al-Baqarah — Ayat al-Kursi (Summary)',
      meaningUrduInDevanagari:
          'तर्जुमा: अल्लाह के सिवा कोई माबूद नहीं; वह हमेशा ज़िंदा और सबका थामने वाला है, उसे न ऊँघ आती है न नींद। ज़मीन व आसमान की हर चीज़ उसी की है।',
      meaningEnglish:
          'Summary: There is no deity except Him, the Ever-Living and Sustainer; neither drowsiness nor sleep overtakes Him, and all in heavens and earth belongs to Him.',
    ),
    SurahInfo(
      number: '2B',
      nameArabic: 'خواتيم البقرة',
      nameUrduInDevanagari: 'सूरह अल-बक़रह — आख़िरी दो आयतें (सार)',
      nameEnglish: 'Surah Al-Baqarah — Last Two Verses (Summary)',
      meaningUrduInDevanagari:
          'तर्जुमा: ईमान वाला रब, फ़रिश्तों, किताबों और रसूलों पर यक़ीन रखता है; अल्लाह किसी पर उसकी ताक़त से ज़्यादा बोझ नहीं डालता और मदद व मग़फ़िरत की दुआ सिखाता है।',
      meaningEnglish:
          'Summary: Affirming faith in Allah, His angels, books, and messengers; Allah burdens no soul beyond its capacity and teaches supplication for forgiveness and help.',
    ),
    SurahInfo(
      number: '92',
      nameArabic: 'الليل',
      nameUrduInDevanagari: 'सूरह अल-लैल (वल्लैलि इज़ा यग़शा)',
      nameEnglish: 'Surah Al-Layl',
      meaningUrduInDevanagari:
          'तर्जुमा: रात और दिन की क़सम; नेकी व तक़वा अपनाने वालों के लिए आसानी और भलाई का वादा है।',
      meaningEnglish:
          'Summary: Swearing by night and day, contrasting generosity and piety with greed and neglect.',
    ),
    SurahInfo(
      number: '93',
      nameArabic: 'الضحى',
      nameUrduInDevanagari: 'सूरह अद-दुहा',
      nameEnglish: 'Surah Ad-Duhaa',
      meaningUrduInDevanagari:
          'तर्जुमा: रब ने न छोड़ा है और न नाराज़ हुआ; आने वाला वक़्त बेहतर है और रब की नेमतों का ज़िक्र करने की हिदायत है।',
      meaningEnglish:
          'Summary: Reassurance from the Lord that the hereafter is better, recalling past favors and kindness.',
    ),
    SurahInfo(
      number: '94',
      nameArabic: 'الشرح',
      nameUrduInDevanagari: 'सूरह अल-इंशिराह',
      nameEnglish: 'Surah Ash-Sharh',
      meaningUrduInDevanagari:
          'तर्जुमा: दिल को सुकून और बोझ हल्का करने का ज़िक्र; बेशक हर तंगी के साथ आसानी है।',
      meaningEnglish:
          'Summary: Expanding the chest and easing burdens, affirming that ease accompanies hardship.',
    ),
    SurahInfo(
      number: '95',
      nameArabic: 'التين',
      nameUrduInDevanagari: 'सूरह अत-तीन',
      nameEnglish: 'Surah At-Tin',
      meaningUrduInDevanagari:
          'तर्जुमा: इंसान को बेहतरीन सांचे में पैदा करने का ज़िक्र और ईमान व नेक अमल वालों का बदला।',
      meaningEnglish:
          'Summary: Creating humanity in the best form and rewarding faith and righteous deeds.',
    ),
    SurahInfo(
      number: '96',
      nameArabic: 'العلق',
      nameUrduInDevanagari: 'सूरह अल-अलक़',
      nameEnglish: 'Surah Al-Alaq',
      meaningUrduInDevanagari:
          'तर्जुमा: अपने रब के नाम से पढ़ने और इल्म सीखने की शुरुआत का ज़िक्र।',
      meaningEnglish:
          'Summary: Command to read in the name of the Creator who taught humanity what it did not know.',
    ),
    SurahInfo(
      number: '97',
      nameArabic: 'القدر',
      nameUrduInDevanagari: 'सूरह अल-क़द्र',
      nameEnglish: 'Surah Al-Qadr',
      meaningUrduInDevanagari:
          'तर्जुमा: शब-ए-क़द्र की बरकत का ज़िक्र जो हज़ार महीनों से बेहतर है और फ़रिश्तों व सलामती की रात है।',
      meaningEnglish:
          'Summary: The Night of Decree is better than a thousand months, filled with peace until dawn.',
    ),
    SurahInfo(
      number: '98',
      nameArabic: 'البينة',
      nameUrduInDevanagari: 'सूरह अल-बय्यिनह',
      nameEnglish: 'Surah Al-Bayyinah',
      meaningUrduInDevanagari:
          'तर्जुमा: साफ़ दलील के साथ इख़लास से अल्लाह की इबादत करने और नेक अमल वालों के जन्नत के बदले का ज़िक्र।',
      meaningEnglish:
          'Summary: Clear proof, sincere devotion to Allah, and the reward for the righteous.',
    ),
    SurahInfo(
      number: '99',
      nameArabic: 'الزلزلة',
      nameUrduInDevanagari: 'सूरह अज़-ज़लज़लह',
      nameEnglish: 'Surah Az-Zalzalah',
      meaningUrduInDevanagari:
          'तर्जुमा: क़यामत के दिन ज़मीन के हिलने और हर छोटे-बड़े नेक या बुरे अमल के सामने आने का ज़िक्र।',
      meaningEnglish:
          'Summary: Earth quaking on the final day and every deed, even minute, being seen.',
    ),
    SurahInfo(
      number: '100',
      nameArabic: 'العاديات',
      nameUrduInDevanagari: 'सूरह अल-आदियात',
      nameEnglish: 'Surah Al-Adiyat',
      meaningUrduInDevanagari:
          'तर्जुमा: इंसान की नाशुक्री और दिल के राज़ों के ज़ाहिर होने का ज़िक्र।',
      meaningEnglish:
          'Summary: Human ingratitude toward the Lord and the exposure of what is within hearts.',
    ),
    SurahInfo(
      number: '101',
      nameArabic: 'القارعة',
      nameUrduInDevanagari: 'सूरह अल-क़ारिअह',
      nameEnglish: 'Surah Al-Qari\'ah',
      meaningUrduInDevanagari:
          'तर्जुमा: क़यामत की खड़खड़ाहट और नेकियों के पलड़े भारी होने पर पसंदीदा ज़िंदगी का ज़िक्र।',
      meaningEnglish:
          'Summary: The striking calamity and weighing of deeds determining one\'s state.',
    ),
    SurahInfo(
      number: '102',
      nameArabic: 'التكاثر',
      nameUrduInDevanagari: 'सूरह अत-तकासुर',
      nameEnglish: 'Surah At-Takathur',
      meaningUrduInDevanagari:
          'तर्जुमा: दुनियावी ज़्यादती की होड़ में ग़फ़लत और नेमतों के बारे में सवाल होने का ज़िक्र।',
      meaningEnglish:
          'Summary: Rivalry in worldly gain distracting people until accountability for blessings.',
    ),
    SurahInfo(
      number: '103',
      nameArabic: 'العصر',
      nameUrduInDevanagari: 'सूरह अल-अस्र',
      nameEnglish: 'Surah Al-Asr',
      meaningUrduInDevanagari:
          'तर्जुमा: ज़माने की क़सम; ईमान, नेक अमल, हक़ और सब्र की नसीहत करने वालों के सिवा इंसान ख़सारे में है।',
      meaningEnglish:
          'Summary: Time witnesses loss except for those with faith, good deeds, truth, and patience.',
    ),
    SurahInfo(
      number: '104',
      nameArabic: 'الهمزة',
      nameUrduInDevanagari: 'सूरह अल-हुमज़ह',
      nameEnglish: 'Surah Al-Humazah',
      meaningUrduInDevanagari:
          'तर्जुमा: दूसरों पर ताना कसने, ऐब निकालने और माल जमा करने की बुरी अंजामकारी का ज़िक्र।',
      meaningEnglish:
          'Summary: Warning against backbiting, mocking, and hoarding wealth without mindfulness.',
    ),
    SurahInfo(
      number: '105',
      nameArabic: 'الفيل',
      nameUrduInDevanagari: 'सूरह अल-फ़ील',
      nameEnglish: 'Surah Al-Fil',
      meaningUrduInDevanagari:
          'तर्जुमा: हाथी वालों के ख़िलाफ़ अल्लाह की क़ुदरत और उनकी नाकामी का ज़िक्र।',
      meaningEnglish:
          'Summary: How the Lord thwarted the companions of the elephant.',
    ),
    SurahInfo(
      number: '106',
      nameArabic: 'قريش',
      nameUrduInDevanagari: 'सूरह क़ुरैश',
      nameEnglish: 'Surah Quraysh',
      meaningUrduInDevanagari:
          'तर्जुमा: क़ुरैश के सफ़र व अमन की नेमतों के बदले काबा के रब की इबादत करने की ताकीद।',
      meaningEnglish:
          'Summary: Urging Quraysh to worship the Lord of the House in gratitude for security and provision.',
    ),
    SurahInfo(
      number: '107',
      nameArabic: 'الماعون',
      nameUrduInDevanagari: 'सूरह अल-माऊन',
      nameEnglish: 'Surah Al-Ma\'un',
      meaningUrduInDevanagari:
          'तर्जुमा: यतीम व ज़रूरतमंद की मदद, नमाज़ में ग़फ़लत और दिखावे से बचने की नसीहत।',
      meaningEnglish:
          'Summary: Condemning neglect of orphans and the needy, heedlessness in prayer, and show-off.',
    ),
    SurahInfo(
      number: '108',
      nameArabic: 'الكوثر',
      nameUrduInDevanagari: 'सूरह अल-कौसर',
      nameEnglish: 'Surah Al-Kawthar',
      meaningUrduInDevanagari:
          'तर्जुमा: अता की गई बेपनाह भलाई के शुक्र में रब के लिए नमाज़ पढ़ने और क़ुर्बानी करने का हुक्म।',
      meaningEnglish:
          'Summary: Granted abundant good; pray to your Lord and offer sacrifice.',
    ),
    SurahInfo(
      number: '109',
      nameArabic: 'الكافرون',
      nameUrduInDevanagari: 'सूरह अल-काफ़िरून',
      nameEnglish: 'Surah Al-Kafirun',
      meaningUrduInDevanagari:
          'तर्जुमा: शिर्क व कुफ़्र से साफ़ फ़र्क़ और अपने दीन पर क़ायम रहने का ऐलान।',
      meaningEnglish:
          'Summary: Clear distinction in worship and faith: to you your way, and to me mine.',
    ),
    SurahInfo(
      number: '110',
      nameArabic: 'النصر',
      nameUrduInDevanagari: 'सूरह अन-नस्र',
      nameEnglish: 'Surah An-Nasr',
      meaningUrduInDevanagari:
          'तर्जुमा: अल्लाह की मदद और फ़तह मिलने पर उसकी हम्द, तस्बीह और अस्तग़फ़ार करने की हिदायत।',
      meaningEnglish:
          'Summary: When Allah\'s help and victory come, glorify Him and seek His forgiveness.',
    ),
    SurahInfo(
      number: '111',
      nameArabic: 'المسد',
      nameUrduInDevanagari: 'सूरह अल-मसद',
      nameEnglish: 'Surah Al-Masad',
      meaningUrduInDevanagari:
          'तर्जुमा: दीन की मुख़ालफ़त करने वाले के माल व अमल के बेकार होने का ज़िक्र।',
      meaningEnglish:
          'Summary: Wealth and gain do not avail those who oppose truth with hostility.',
    ),
    SurahInfo(
      number: '112',
      nameArabic: 'الإخلاص',
      nameUrduInDevanagari: 'सूरह अल-इख़लास',
      nameEnglish: 'Surah Al-Ikhlas',
      meaningUrduInDevanagari:
          'तर्जुमा: अल्लाह की एकतानता (तौहीद) — वह एक है, बेनियाज़ है, न किसी से जन्मा न किसी को जना और कोई उसका हमसर नहीं।',
      meaningEnglish:
          'Summary: Pure monotheism: Allah is One, Eternal Refuge, neither begetting nor begotten, with no equal.',
    ),
    SurahInfo(
      number: '113',
      nameArabic: 'الفلق',
      nameUrduInDevanagari: 'सूरह अल-फ़लक़',
      nameEnglish: 'Surah Al-Falaq',
      meaningUrduInDevanagari:
          'तर्जुमा: सुबह के रब से हर पैदा की गई चीज़ के शर, अंधेरे, गांठ फूंकने और हसद करने वालों के शर से पनाह मांगना।',
      meaningEnglish:
          'Summary: Seeking refuge in the Lord of dawn from harm of creation, night, sorcery, and envy.',
    ),
    SurahInfo(
      number: '114',
      nameArabic: 'الناس',
      nameUrduInDevanagari: 'सूरह अन-नास',
      nameEnglish: 'Surah An-Nas',
      meaningUrduInDevanagari:
          'तर्जुमा: लोगों के रब, बादशाह और माबूद से दिलों में वसवसा डालने वाले के शर से पनाह मांगना।',
      meaningEnglish:
          'Summary: Seeking refuge in the Lord, King, and God of mankind from whispering evil.',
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
      arabicText:
          'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً',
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
