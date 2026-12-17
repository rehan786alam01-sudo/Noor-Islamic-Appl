class AbhyasKhadaZerWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasKhadaZerWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasKhadaZerHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasKhadaZerHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasKhadaZerWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasKhadaZerHijjeNote hijjeNote = AbhyasKhadaZerHijjeNote(
    title: 'हिज्जे',
    hindiRule:
        'हमज़ा खड़ी ज़ेर ई - लाम खड़ा ज़बर ला - ईला - फ़ा ज़ेर फ़ी - ईलाफ़ी। ज़ेर को थोड़ा भी ना खींचे ओर मज्हूल भी ना होने दे।',
    englishRule:
        'Hamza Khadi Zer I - Lam Khada Zabar La - Ila - Fa Zer Fi - Ilafi. Do not stretch Zer or make it majhool.',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 12 शब्द-कार्ड
  static const List<AbhyasKhadaZerWordItem> items = <AbhyasKhadaZerWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasKhadaZerWordItem(
      id: 'ilafi',
      arabic: 'اٖيلٰفِ',
      hindiReading: 'ईलाफ़ि',
      englishReading: 'Ilafi',
      hasStar: true,
    ),
    AbhyasKhadaZerWordItem(
      id: 'bihi',
      arabic: 'بِهٖ',
      hindiReading: 'बिही',
      englishReading: 'Bihi',
    ),
    AbhyasKhadaZerWordItem(
      id: 'ibadihi',
      arabic: 'عِبَادِهٖ',
      hindiReading: 'इबादिही',
      englishReading: '\'Ibadihi',
    ),
    AbhyasKhadaZerWordItem(
      id: 'rusulihi',
      arabic: 'رُسُلِهٖ',
      hindiReading: 'रुसुलिही',
      englishReading: 'Rusulihi',
    ),

    // Row 2 (RTL: right to left)
    AbhyasKhadaZerWordItem(
      id: 'nurihi',
      arabic: 'نُورِهٖ',
      hindiReading: 'नूरिही',
      englishReading: 'Nurihi',
    ),
    AbhyasKhadaZerWordItem(
      id: 'waqilihi',
      arabic: 'وَقِيلِهٖ',
      hindiReading: 'वक़ीलिही',
      englishReading: 'Waqilihi',
    ),
    AbhyasKhadaZerWordItem(
      id: 'hadhihi',
      arabic: 'هٰذِهٖ',
      hindiReading: 'हाज़िही',
      englishReading: 'Hadhihi',
    ),
    AbhyasKhadaZerWordItem(
      id: 'bikalimatihi',
      arabic: 'بِكَلِمَتِهٖ',
      hindiReading: 'बिकलिमतिही',
      englishReading: 'Bikalimatihi',
    ),

    // Row 3 (RTL: right to left)
    AbhyasKhadaZerWordItem(
      id: 'biayatihi',
      arabic: 'بِاٰيَتِهٖ',
      hindiReading: 'बिआयतिही',
      englishReading: 'Bi\'ayatihi',
    ),
    AbhyasKhadaZerWordItem(
      id: 'fihi',
      arabic: 'فِيهٖ',
      hindiReading: 'फ़ीही',
      englishReading: 'Fihi',
    ),

    // Row 4 (RTL: right to left)
    AbhyasKhadaZerWordItem(
      id: 'bikitabihi',
      arabic: 'بِكِتَابِهٖ',
      hindiReading: 'बिकिताबिही',
      englishReading: 'Bikitabihi',
    ),
    AbhyasKhadaZerWordItem(
      id: 'biyaminihi',
      arabic: 'بِيَمِينِهٖ',
      hindiReading: 'बियमीनिही',
      englishReading: 'Biyaminihi',
    ),
  ];
}
