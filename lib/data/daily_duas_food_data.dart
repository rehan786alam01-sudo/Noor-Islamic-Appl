class DailyDuaItem {
  final int order;
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const DailyDuaItem({
    required this.order,
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class DailyDuasFoodData {
  static const String sectionTitleHindi = 'दुआ';
  static const String sectionTitleEnglish = 'Daily Duas';
  static const String pageNumberLabel = '146';

  // स्क्रीनशॉट (1797536572207.jpeg / पेज 146) के अनुसार खाने-पीने की दुआएँ
  static const List<DailyDuaItem> duas = <DailyDuaItem>[
    DailyDuaItem(
      order: 1,
      id: 'dua_forgot_bismillah_start',
      titleHindi: 'अगर शुरू में बिस्मिल्लाह भूल गया हो तो याद आने पर ये दुआ पढ़ें।',
      titleEnglish: 'If you forget to say Bismillah at the start, recite this when you remember.',
      arabic: 'بِسْمِ اللّٰهِ اَوَّلَهٗ وَاٰخِرَهٗ',
      hindiReading: 'बिस्मिल्लाहि अव्वलहू व आख़िरहू',
      englishReading: 'Bismillahi awwalahu wa akhirahu',
      translationHindi:
          'तर्जुमा: अल्लाह के नाम से, इसके शुरू में भी और इसके आख़िर में भी।',
      translationEnglish:
          'Translation: In the name of Allah, at its beginning and at its end.',
    ),
    DailyDuaItem(
      order: 2,
      id: 'dua_before_eating',
      titleHindi: 'खाना खाने से पहले ये दुआ पढ़ें।',
      titleEnglish: 'Dua before eating food.',
      arabic: 'بِسْمِ اللّٰهِ وَعَلٰى بَرَكَةِ اللّٰهِ',
      hindiReading: 'बिस्मिल्लाहि व अला बरकतिल्लाह',
      englishReading: 'Bismillahi wa \'ala barakatillah',
      translationHindi:
          'तर्जुमा: अल्लाह के नाम से और अल्लाह की बरकत पर (मैं खाना शुरू करता हूँ)।',
      translationEnglish:
          'Translation: In the name of Allah and with the blessings of Allah.',
    ),
    DailyDuaItem(
      order: 3,
      id: 'dua_after_eating',
      titleHindi: 'खाना खाने के बाद ये दुआ पढ़ें।',
      titleEnglish: 'Dua after eating food.',
      arabic: 'اَلْحَمْدُ لِلّٰهِ الَّذِيْ اَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِيْنَ',
      hindiReading: 'अलह़मदु लिल्लाहिल लज़ी अतअ़मना वसक़ाना वजअ़लना मिनल मुस्लिमीन',
      englishReading: 'Alhamdulillahil-ladhi at\'amana wa saqana wa ja\'alana minal-muslimin',
      translationHindi:
          'तर्जुमा: तमाम तारीफ़ें अल्लाह के लिए हैं, जिसने हमें खिलाया और पिलाया और हमें मुसलमानों में से बनाया।',
      translationEnglish:
          'Translation: All praise is due to Allah, who has fed us and given us drink, and made us among the Muslims.',
    ),
    DailyDuaItem(
      order: 4,
      id: 'dua_after_drinking_milk',
      titleHindi: 'दूध पीने के बाद ये दुआ पढ़ें।',
      titleEnglish: 'Dua after drinking milk.',
      arabic: 'اَللّٰهُمَّ بَارِكْ لَنَا فِيْهِ وَزِدْنَا مِنْهُ',
      hindiReading: 'अल्लाहुम्मा बारिक लना फ़ीहि व ज़िदना मिन्हु',
      englishReading: 'Allahumma barik lana fihi wa zidna minhu',
      translationHindi:
          'तर्जुमा: ऐ अल्लाह! हमारे लिए इसमें बरकत दे और हमें इसमें से ज़्यादा अता फ़रमा।',
      translationEnglish:
          'Translation: O Allah, bless it for us and give us more of it.',
    ),
  ];
}
