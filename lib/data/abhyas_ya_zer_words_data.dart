class AbhyasYaZerWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasYaZerWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasYaZerHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasYaZerHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasYaZerWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasYaZerHijjeNote hijjeNote = AbhyasYaZerHijjeNote(
    title: 'हिज्जे',
    hindiRule: 'दा या ज़ेर दी - नून या ज़ेर नी - दीनी',
    englishRule: 'Dal Ya Zer Di - Noon Ya Zer Ni - Dini',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 14 शब्द-कार्ड
  static const List<AbhyasYaZerWordItem> items = <AbhyasYaZerWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasYaZerWordItem(
      id: 'dini',
      arabic: 'دِينِي',
      hindiReading: 'दीनी',
      englishReading: 'Dini',
      hasStar: true,
    ),
    AbhyasYaZerWordItem(
      id: 'fihi',
      arabic: 'فِيهِ',
      hindiReading: 'फ़ीहि',
      englishReading: 'Fihi',
    ),
    AbhyasYaZerWordItem(
      id: 'arini',
      arabic: 'اَرِنِي',
      hindiReading: 'अरिनि',
      englishReading: 'Arini',
    ),
    AbhyasYaZerWordItem(
      id: 'kitabi',
      arabic: 'كِتَابِي',
      hindiReading: 'किताबी',
      englishReading: 'Kitabi',
    ),

    // Row 2 (RTL: right to left)
    AbhyasYaZerWordItem(
      id: 'ujibu',
      arabic: 'اُجِيبُ',
      hindiReading: 'उजीबु',
      englishReading: 'Ujibu',
    ),
    AbhyasYaZerWordItem(
      id: 'yuwari',
      arabic: 'يُوَارِي',
      hindiReading: 'युवारी',
      englishReading: 'Yuwari',
    ),
    AbhyasYaZerWordItem(
      id: 'mafatihu',
      arabic: 'مَفَاتِيحُ',
      hindiReading: 'मफ़ातीहु',
      englishReading: 'Mafatihu',
    ),
    AbhyasYaZerWordItem(
      id: 'raziqina',
      arabic: 'رَازِقِينَ',
      hindiReading: 'राज़िक़ीन',
      englishReading: 'Raziqina',
    ),

    // Row 3 (RTL: right to left)
    AbhyasYaZerWordItem(
      id: 'ibadi',
      arabic: 'عِبَادِي',
      hindiReading: 'इबादी',
      englishReading: '\'Ibadi',
    ),
    AbhyasYaZerWordItem(
      id: 'adhabi',
      arabic: 'عَذَابِي',
      hindiReading: 'अज़ाबी',
      englishReading: '\'Adhabi',
    ),
    AbhyasYaZerWordItem(
      id: 'tamathilu',
      arabic: 'تَمَاثِيلُ',
      hindiReading: 'तमासील',
      englishReading: 'Tamathilu',
    ),

    // Row 4 (RTL: right to left)
    AbhyasYaZerWordItem(
      id: 'maqadiru',
      arabic: 'مَقَادِيرُ',
      hindiReading: 'मक़ादीरु',
      englishReading: 'Maqadiru',
    ),
    AbhyasYaZerWordItem(
      id: 'akhihi',
      arabic: 'اَخِيهِ',
      hindiReading: 'अख़ीहि',
      englishReading: 'Akhihi',
    ),
    AbhyasYaZerWordItem(
      id: 'banihi',
      arabic: 'بَنِيهِ',
      hindiReading: 'बनीहि',
      englishReading: 'Banihi',
    ),
  ];
}
