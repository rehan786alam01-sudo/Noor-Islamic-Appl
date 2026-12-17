class AbhyasWawPeshWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasWawPeshWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasWawPeshHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasWawPeshHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasWawPeshWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasWawPeshHijjeNote hijjeNote = AbhyasWawPeshHijjeNote(
    title: 'हिज्जे',
    hindiRule:
        'नून वाव पेश नू - हा पेश हू - नूहू। पेश को थोड़ा भी ना खींचे ओर मज्हूल भी ना होने दे।',
    englishRule:
        'Noon Waw Pesh Nu - Ha Pesh Hu - Nuhu. Do not stretch Pesh or make it majhool.',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 14 शब्द-कार्ड
  static const List<AbhyasWawPeshWordItem> items = <AbhyasWawPeshWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasWawPeshWordItem(
      id: 'nuhu',
      arabic: 'نُوحُ',
      hindiReading: 'नूहू',
      englishReading: 'Nuhu',
      hasStar: true,
    ),
    AbhyasWawPeshWordItem(
      id: 'turu',
      arabic: 'طُورُ',
      hindiReading: 'तूरू',
      englishReading: 'Turu',
    ),
    AbhyasWawPeshWordItem(
      id: 'tubu',
      arabic: 'تُوبُوا',
      hindiReading: 'तूबू',
      englishReading: 'Tubu',
    ),
    AbhyasWawPeshWordItem(
      id: 'nuru',
      arabic: 'نُورُ',
      hindiReading: 'नूरू',
      englishReading: 'Nuru',
    ),

    // Row 2 (RTL: right to left)
    AbhyasWawPeshWordItem(
      id: 'qalu',
      arabic: 'قَالُوا',
      hindiReading: 'क़ालू',
      englishReading: 'Qalu',
    ),
    AbhyasWawPeshWordItem(
      id: 'yuha',
      arabic: 'يُوحَى',
      hindiReading: 'यूहा',
      englishReading: 'Yuha',
    ),
    AbhyasWawPeshWordItem(
      id: 'yaqumu',
      arabic: 'يَقُومُ',
      hindiReading: 'यक़ूमू',
      englishReading: 'Yaqumu',
    ),
    AbhyasWawPeshWordItem(
      id: 'takunu',
      arabic: 'تَكُونُ',
      hindiReading: 'तकूनू',
      englishReading: 'Takunu',
    ),

    // Row 3 (RTL: right to left)
    AbhyasWawPeshWordItem(
      id: 'harunu',
      arabic: 'هَارُونُ',
      hindiReading: 'हारूनू',
      englishReading: 'Harunu',
    ),
    AbhyasWawPeshWordItem(
      id: 'qarunu',
      arabic: 'قَارُونُ',
      hindiReading: 'क़ारूनू',
      englishReading: 'Qarunu',
    ),
    AbhyasWawPeshWordItem(
      id: 'dakhiruna',
      arabic: 'دَاخِرُونَ',
      hindiReading: 'दाख़िरून',
      englishReading: 'Dakhiruna',
    ),
    AbhyasWawPeshWordItem(
      id: 'sabaquna',
      arabic: 'سَبَقُونَا',
      hindiReading: 'सबक़ूना',
      englishReading: 'Sabaquna',
    ),

    // Row 4 (RTL: right to left)
    AbhyasWawPeshWordItem(
      id: 'basituna',
      arabic: 'بَاسِطُونَ',
      hindiReading: 'बासितून',
      englishReading: 'Basituna',
    ),
    AbhyasWawPeshWordItem(
      id: 'rajiuna',
      arabic: 'رَاجِعُونَ',
      hindiReading: 'राजिऊन',
      englishReading: 'Raji\'una',
    ),
  ];
}
