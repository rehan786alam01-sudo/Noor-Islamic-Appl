enum IdghamRaSourceType {
  noonSakin,
  tanween,
}

class IdghamRaExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final IdghamRaSourceType sourceType;
  final String noteHindi;
  final String noteEnglish;

  const IdghamRaExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.sourceType,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class IdghamRaData {
  static const String lessonTitleHindi = 'इदगाम रॉ';
  static const String lessonTitleEnglish = 'Idgham Ra (Assimilation into Ra without Ghunnah)';
  static const String pageNumberLabel = '108';

  static const String ruleSummaryHindi =
      'जब नून साकिन (نْ) या तनवीन (ً ، ٍ ، ٌ) के बाद रा (ر) आए तो नून/तनवीन को बिना गुन्ना के सीधे रा (رَّ) में मिलाकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When Noon Sakin (نْ) or Tanween is followed by Ra (ر), assimilate directly into Ra without nasal ghunnah.';

  // स्क्रीनशॉट (1000197436.jpg / पेज 108) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 4 उदाहरण
  static const List<IdghamRaExampleItem> items = <IdghamRaExampleItem>[
    // Row 1 (RTL: right to left)
    IdghamRaExampleItem(
      id: 'r1_muhammadur_rasulullahi',
      arabic: 'مُحَمَّدٌ رَّسُولُ اللّٰهِ',
      hindiReading: 'मुह़म्मदुर्रसूलुल्लाहि',
      englishReading: 'Muhammadur-Rasulullahi',
      sourceType: IdghamRaSourceType.tanween,
      noteHindi: 'مُحَمَّدٌ के दो पेश (तनवीन) के बाद رَّسُولُ का रा (رَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Tanween on Muhammadun meets Ra (رَّ) without ghunnah.',
    ),
    IdghamRaExampleItem(
      id: 'r1_min_rabbika',
      arabic: 'مِنْ رَّبِّكَ',
      hindiReading: 'मिर्रब्बिका',
      englishReading: 'Mir-Rabbika',
      sourceType: IdghamRaSourceType.noonSakin,
      noteHindi: 'مِنْ के नून साकिन के बाद رَّبِّكَ का रा (رَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Noon Sakin in Min meets Ra (رَّ) without ghunnah.',
    ),

    // Row 2 (RTL: right to left)
    IdghamRaExampleItem(
      id: 'r2_raufur_rahimun',
      arabic: 'رَءُوْفٌ رَّحِيمٌ',
      hindiReading: 'रऊफ़ुर्रह़ीमुन्',
      englishReading: 'Ra\'ufur-Rahimun',
      sourceType: IdghamRaSourceType.tanween,
      noteHindi: 'رَءُوْفٌ के दो पेश (तनवीन) के बाद رَّحِيمٌ का रा (رَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Tanween on Ra\'ufun meets Ra (رَّ) without ghunnah.',
    ),
    IdghamRaExampleItem(
      id: 'r2_ishatir_radiyatin',
      arabic: 'عِيشَةٍ رَّاضِيَةٍ',
      hindiReading: 'ईशतिर्रद़ियतिन',
      englishReading: '\'Ishatir-Radiyatin',
      sourceType: IdghamRaSourceType.tanween,
      noteHindi: 'عِيشَةٍ के दो ज़ेर (तनवीन) के बाद رَّاضِيَةٍ का रा (رَّ) आया है; बिना गुन्ना के मिलाकर पढ़ेंगे।',
      noteEnglish: 'Tanween on \'Ishatin meets Ra (رَّ) without ghunnah.',
    ),
  ];
}
