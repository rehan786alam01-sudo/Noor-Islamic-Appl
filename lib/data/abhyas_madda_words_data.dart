class AbhyasMaddaWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasMaddaWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasMaddaHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasMaddaHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasMaddaWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasMaddaHijjeNote hijjeNote = AbhyasMaddaHijjeNote(
    title: 'हिज्जे',
    hindiRule:
        'ज़ा अलिफ़ ज़बर ज़ा - दाल ज़बर दा - ज़ादा। ज़बर को थोड़ा भी ना खींचे और मज्हूल भी ना होने दे।',
    englishRule:
        'Za Alif Zabar Za - Dal Zabar Da - Zada. Do not stretch Zabar or make it majhool.',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 12 शब्द-कार्ड
  static const List<AbhyasMaddaWordItem> items = <AbhyasMaddaWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasMaddaWordItem(
      id: 'zada',
      arabic: 'زَادَ',
      hindiReading: 'ज़ादा',
      englishReading: 'Zada',
      hasStar: true,
    ),
    AbhyasMaddaWordItem(
      id: 'khafa',
      arabic: 'خَافَ',
      hindiReading: 'ख़ाफ़ा',
      englishReading: 'Khafa',
    ),
    AbhyasMaddaWordItem(
      id: 'taba',
      arabic: 'تَابَ',
      hindiReading: 'ताबा',
      englishReading: 'Taba',
    ),
    AbhyasMaddaWordItem(
      id: 'jahada',
      arabic: 'جَاهَدَ',
      hindiReading: 'जाहिदा',
      englishReading: 'Jahada',
    ),

    // Row 2 (RTL: right to left)
    AbhyasMaddaWordItem(
      id: 'hasaba',
      arabic: 'حَاسَبَ',
      hindiReading: 'हासबा',
      englishReading: 'Hasaba',
    ),
    AbhyasMaddaWordItem(
      id: 'junahu',
      arabic: 'جُنَاحُ',
      hindiReading: 'जुनाहु',
      englishReading: 'Junahu',
    ),
    AbhyasMaddaWordItem(
      id: 'sharaba',
      arabic: 'شَارَبَ',
      hindiReading: 'शारबा',
      englishReading: 'Sharaba',
    ),
    AbhyasMaddaWordItem(
      id: 'faragha',
      arabic: 'فَرَاغَ',
      hindiReading: 'फ़राग़ा',
      englishReading: 'Faragha',
    ),

    // Row 3 (RTL: right to left)
    AbhyasMaddaWordItem(
      id: 'khadia',
      arabic: 'خَادَعَ',
      hindiReading: 'ख़ादिअ',
      englishReading: 'Khadi\'a',
    ),
    AbhyasMaddaWordItem(
      id: 'qatala',
      arabic: 'قَاتَلَ',
      hindiReading: 'क़ातिला',
      englishReading: 'Qatala',
    ),
    AbhyasMaddaWordItem(
      id: 'sabira',
      arabic: 'صَابَرَ',
      hindiReading: 'साबिरा',
      englishReading: 'Sabira',
    ),
    AbhyasMaddaWordItem(
      id: 'taala',
      arabic: 'تَعَالَ',
      hindiReading: 'तआला',
      englishReading: 'Ta\'ala',
    ),
  ];
}
