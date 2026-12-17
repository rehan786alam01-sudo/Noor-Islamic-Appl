class AbhyasKhadaZabarWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasKhadaZabarWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasKhadaZabarHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasKhadaZabarHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasKhadaZabarWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasKhadaZabarHijjeNote hijjeNote = AbhyasKhadaZabarHijjeNote(
    title: 'हिज्जे',
    hindiRule:
        'हमज़ा खड़ा ज़बर आ - दाल ज़बर दा - आदा - मीम ज़बर मा - आ-दा-मा। ज़बर को थोड़ा भी ना खींचे।',
    englishRule:
        'Hamza Khada Zabar A - Dal Zabar Da - Ada - Meem Zabar Ma - A-da-ma. Do not stretch Zabar.',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 12 शब्द-कार्ड
  static const List<AbhyasKhadaZabarWordItem> items = <AbhyasKhadaZabarWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasKhadaZabarWordItem(
      id: 'adama',
      arabic: 'اٰدَمَ',
      hindiReading: 'आदमा',
      englishReading: 'Adama',
      hasStar: true,
    ),
    AbhyasKhadaZabarWordItem(
      id: 'amana',
      arabic: 'اٰمَنَ',
      hindiReading: 'आमाना',
      englishReading: 'Amana',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'maliki',
      arabic: 'مٰلِكِ',
      hindiReading: 'मालिकि',
      englishReading: 'Maliki',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'abawahu',
      arabic: 'اَبَوٰهُ',
      hindiReading: 'अबवाहु',
      englishReading: 'Abawahu',
    ),

    // Row 2 (RTL: right to left)
    AbhyasKhadaZabarWordItem(
      id: 'samawati',
      arabic: 'سَمٰوٰتِ',
      hindiReading: 'समावाति',
      englishReading: 'Samawati',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'ghuwaina',
      arabic: 'غُوٰينَ',
      hindiReading: 'ग़ुवाइना',
      englishReading: 'Ghuwaina',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'yuslihu',
      arabic: 'يُصْلِحُ',
      hindiReading: 'युस्लिहु',
      englishReading: 'Yuslihu',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'ilahana',
      arabic: 'اِلٰهَنَا',
      hindiReading: 'इलाहाना',
      englishReading: 'Ilahana',
    ),

    // Row 3 (RTL: right to left)
    AbhyasKhadaZabarWordItem(
      id: 'hadha',
      arabic: 'هٰذَا',
      hindiReading: 'हाज़ा',
      englishReading: 'Hadha',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'kutubu',
      arabic: 'كُتُبُ',
      hindiReading: 'कुतुबु',
      englishReading: 'Kutubu',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'rusuliti',
      arabic: 'رُسُلِتِ',
      hindiReading: 'रुसुलिति',
      englishReading: 'Rusuliti',
    ),
    AbhyasKhadaZabarWordItem(
      id: 'dhalika',
      arabic: 'ذٰلِكَ',
      hindiReading: 'ज़ालिका',
      englishReading: 'Dhalika',
    ),
  ];
}
