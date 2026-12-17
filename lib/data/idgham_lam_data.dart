enum IdghamLamSourceType {
  noonSakin,
  tanween,
}

class IdghamLamExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final IdghamLamSourceType sourceType;
  final String noteHindi;
  final String noteEnglish;

  const IdghamLamExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.sourceType,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class IdghamLamData {
  static const String lessonTitleHindi = 'इदगाम लाम';
  static const String lessonTitleEnglish = 'Idgham Lam (Assimilation into Lam without Ghunnah)';
  static const String pageNumberLabel = '109';

  static const String ruleSummaryHindi =
      'जब नून साकिन (نْ) या तनवीन (ً ، ٍ ، ٌ) के बाद लाम (ل) आए तो बिना गुन्ना के सीधे लाम (لَّ) में मिलाकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When Noon Sakin (نْ) or Tanween is followed by Lam (ل), assimilate directly into Lam without nasal ghunnah.';

  static const String maAlGhunnahRuleNoteHindi =
      'बा मस्क इदगाम मअलगुन्ना - तन्वीन या नून साकिन के बाद हुरूफ़े यरमलून मे से ى , و , م , ن जिनका मजमुआ यू मिन दूसरे कलमे मे आवे तो गुन्ना के साथ मिला कर पढ़ेंगे। इसको इदगामे नाकिस भी कहते हैं।';

  static const String maAlGhunnahRuleNoteEnglish =
      'With Idgham Ma\'al-Ghunnah: when Noon Sakin or Tanween is followed in the next word by one of the letters (ن ، م ، و ، ى — combined as "Yu-Min"), merge with nasal ghunnah; this is also called Idgham Naqis.';

  static const List<String> yuMinLettersArabic = <String>['ن', 'م', 'و', 'ى'];

  // स्क्रीनशॉट (1000197438.jpg / पेज 109) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 6 उदाहरण
  static const List<IdghamLamExampleItem> items = <IdghamLamExampleItem>[
    // Row 1 (RTL: right to left)
    IdghamLamExampleItem(
      id: 'r1_min_ladunhu',
      arabic: 'مِنْ لَّدُنْهُ',
      hindiReading: 'मिल्लदुनह़ु',
      englishReading: 'Mil-Ladunhu',
      sourceType: IdghamLamSourceType.noonSakin,
      noteHindi: 'مِنْ के नून साकिन के बाद لَّدُنْهُ का लाम (لَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Noon Sakin in Min meets Lam (لَّ) without ghunnah.',
    ),
    IdghamLamExampleItem(
      id: 'r1_kullun_lahu',
      arabic: 'كُلٌّ لَّهُ',
      hindiReading: 'कुल्लुल्लह़ु',
      englishReading: 'Kullul-Lahu',
      sourceType: IdghamLamSourceType.tanween,
      noteHindi: 'كُلٌّ के दो पेश (तनवीन) के बाद لَّهُ का लाम (لَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Tanween on Kullun meets Lam (لَّ) without ghunnah.',
    ),
    IdghamLamExampleItem(
      id: 'r1_yakun_lahu',
      arabic: 'يَكُنْ لَّهُ',
      hindiReading: 'यक़ुल्लह़ु',
      englishReading: 'Yakul-Lahu',
      sourceType: IdghamLamSourceType.noonSakin,
      noteHindi: 'يَكُنْ के नून साकिन के बाद لَّهُ का लाम (لَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Noon Sakin in Yakun meets Lam (لَّ) without ghunnah.',
    ),

    // Row 2 (RTL: right to left)
    IdghamLamExampleItem(
      id: 'r2_rizqan_lakum',
      arabic: 'رِزْقًا لَّكُمْ',
      hindiReading: 'रिज़क़ल्लकुम',
      englishReading: 'Rizqal-Lakum',
      sourceType: IdghamLamSourceType.tanween,
      noteHindi: 'رِزْقًا के दो ज़बर (तनवीन) के बाद لَّكُمْ का लाम (لَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Tanween on Rizqan meets Lam (لَّ) without ghunnah.',
    ),
    IdghamLamExampleItem(
      id: 'r2_uffin_lakum',
      arabic: 'اُفٍّ لَّكُمْ',
      hindiReading: 'उफ़्फ़िल्लकुम',
      englishReading: 'Uffil-Lakum',
      sourceType: IdghamLamSourceType.tanween,
      noteHindi: 'اُفٍّ के दो ज़ेर (तनवीन) के बाद لَّكُمْ का लाम (لَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Tanween on Uffin meets Lam (لَّ) without ghunnah.',
    ),
    IdghamLamExampleItem(
      id: 'r2_min_labanin',
      arabic: 'مِنْ لَّبَنٍ',
      hindiReading: 'मिल्लबनिन्',
      englishReading: 'Mil-Labanin',
      sourceType: IdghamLamSourceType.noonSakin,
      noteHindi: 'مِنْ के नून साकिन के बाद لَّبَنٍ का लाम (لَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Noon Sakin in Min meets Lam (لَّ) without ghunnah.',
    ),
  ];
}
