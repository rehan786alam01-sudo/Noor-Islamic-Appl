class KalimaItem {
  final int number;
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;
  final String? wordMeaningHindi;
  final String? wordMeaningEnglish;

  const KalimaItem({
    required this.number,
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
    this.wordMeaningHindi,
    this.wordMeaningEnglish,
  });
}

class KalimateIslamData {
  static const String sectionTitleHindi = '27 कलिमाते इस्लाम';
  static const String sectionTitleEnglish = '27 Kalimahs of Islam';
  static const String pageNumberLabel = '126';

  static const String instructionHindi =
      'हिदायत: बच्चों को अच्छी तरह जुबानी तर्जुमा के साथ याद करा दिये जाए ।';

  static const String instructionEnglish =
      'Instruction: Children should be taught to memorize these well orally along with their translation.';

  // पेज 125 और पेज 126 (1797533504426.jpeg) के अनुसार कलिमाते इस्लाम
  static const List<KalimaItem> kalimas = <KalimaItem>[
    KalimaItem(
      number: 1,
      id: 'kalima_tayyab',
      titleHindi: 'कलमा तय्यब',
      titleEnglish: 'Kalima Tayyab (Word of Purity)',
      arabic: 'لَا اِلٰهَ اِلَّا اللّٰهُ مُحَمَّدٌ رَّسُولُ اللّٰهِ ॰',
      hindiReading: 'ला इलाहा इलल्लाहु मुहम्मदुर्रसूलुल्लाहि !',
      englishReading: 'La ilaha illallahu Muhammadur-Rasulullahi!',
      translationHindi:
          'अल्लाह के सिवा कोई इबादत के लायक नहीं, हज़रत मुहम्मद सलल्लाहो अलैहि वसल्लम अल्लाह के रसूल हैं ।',
      translationEnglish:
          'There is no deity worthy of worship except Allah, and Prophet Muhammad (peace and blessings be upon him) is the Messenger of Allah.',
    ),
    KalimaItem(
      number: 2,
      id: 'kalima_shahadat',
      titleHindi: 'कलमा शहादत',
      titleEnglish: 'Kalima Shahadat (Word of Testimony)',
      arabic:
          'اَشْهَدُ اَنْ لَّا اِلٰهَ اِلَّا اللّٰهُ وَحْدَهُ لَا شَرِيْكَ لَهُ وَ اَشْهَدُ اَنَّ مُحَمَّدًا عَبْدُهُ وَ رَسُولُهُ ॰',
      hindiReading:
          'अश-हदु अल्ला इल्लाहा इल्लल्लाहु वहदहु ला शरीका लहू व अशहदु अन्ना मुहम्मदन अब्दुहु व रसूलुहु ।',
      englishReading:
          'Ash-hadu alla ilaha illallahu wahdahu la sharika lahu wa ash-hadu anna Muhammadan \'abduhu wa rasuluhu.',
      translationHindi:
          'मैं गवाही देता हूँ कि अल्लाह के सिवा कोई माबूद नहीं। वह अकेला है, उसका कोई शरीक नहीं। और मैं गवाही देता हूँ कि (हज़रत) मुहम्मद सलल्लाहो अलैहि वसल्लम उसके बन्दे और रसूल हैं।',
      translationEnglish:
          'I bear witness that there is no deity worthy of worship except Allah; He is alone and has no partner. And I bear witness that Muhammad (peace and blessings be upon him) is His servant and Messenger.',
      wordMeaningHindi: 'माबूद : जिसकी इबादत की जाती है।',
      wordMeaningEnglish: 'Ma\'bud: The One who is worshipped.',
    ),
  ];
}
