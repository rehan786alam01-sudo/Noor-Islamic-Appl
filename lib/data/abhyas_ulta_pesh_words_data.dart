class AbhyasUltaPeshWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasUltaPeshWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasUltaPeshHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasUltaPeshHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasUltaPeshWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasUltaPeshHijjeNote hijjeNote = AbhyasUltaPeshHijjeNote(
    title: 'हिज्जे',
    hindiRule:
        'लाम ज़बर ला - हा उल्टा पेश हू - लहू। ज़बर को थोड़ा भी ना खींचे।',
    englishRule:
        'Lam Zabar La - Ha Ulta Pesh Hu - Lahu. Do not stretch Zabar.',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 12 शब्द-कार्ड
  static const List<AbhyasUltaPeshWordItem> items = <AbhyasUltaPeshWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasUltaPeshWordItem(
      id: 'lahu',
      arabic: 'لَهُٗ',
      hindiReading: 'लहू',
      englishReading: 'Lahu',
      hasStar: true,
    ),
    AbhyasUltaPeshWordItem(
      id: 'dawuda',
      arabic: 'دَاوُدَ',
      hindiReading: 'दाऊदा',
      englishReading: 'Dawuda',
    ),
    AbhyasUltaPeshWordItem(
      id: 'rasuluhu',
      arabic: 'رَسُولُهُٗ',
      hindiReading: 'रसूलुहू',
      englishReading: 'Rasuluhu',
    ),
    AbhyasUltaPeshWordItem(
      id: 'ayatuhu',
      arabic: 'اٰيَاتُهُٗ',
      hindiReading: 'आयातूहू',
      englishReading: 'Ayatuhu',
    ),

    // Row 2 (RTL: right to left)
    AbhyasUltaPeshWordItem(
      id: 'junuduhu',
      arabic: 'جُنُودُهُٗ',
      hindiReading: 'जुनूदूहू',
      englishReading: 'Junuduhu',
    ),
    AbhyasUltaPeshWordItem(
      id: 'tilawatuhu',
      arabic: 'تِلَاوَتُهُٗ',
      hindiReading: 'तिलावतूहू',
      englishReading: 'Tilawatuhu',
    ),
    AbhyasUltaPeshWordItem(
      id: 'warithahu',
      arabic: 'وَرِثَهُٗ',
      hindiReading: 'वरिसहू',
      englishReading: 'Warithahu',
    ),
    AbhyasUltaPeshWordItem(
      id: 'mawazinuhu',
      arabic: 'مَوَازِينُهُٗ',
      hindiReading: 'मवाज़ीनूहू',
      englishReading: 'Mawazinuhu',
    ),

    // Row 3 (RTL: right to left)
    AbhyasUltaPeshWordItem(
      id: 'jaalahu',
      arabic: 'جَعَلَهُٗ',
      hindiReading: 'जअलहू',
      englishReading: 'Ja\'alahu',
    ),
    AbhyasUltaPeshWordItem(
      id: 'mawa',
      arabic: 'مَاٰوٰى',
      hindiReading: 'मावा',
      englishReading: 'Mawa',
    ),
    AbhyasUltaPeshWordItem(
      id: 'ghawuna',
      arabic: 'غَاوُونَ',
      hindiReading: 'ग़ावून',
      englishReading: 'Ghawuna',
    ),
    AbhyasUltaPeshWordItem(
      id: 'qarinuhu',
      arabic: 'قَرِينُهُٗ',
      hindiReading: 'क़रीनूहू',
      englishReading: 'Qarinuhu',
    ),
  ];
}
