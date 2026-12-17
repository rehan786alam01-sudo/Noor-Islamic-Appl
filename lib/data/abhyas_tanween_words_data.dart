class AbhyasTanweenWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasTanweenWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasTanweenWordsData {
  // दाएँ से बाएँ (RTL) क्रम में सभी 12 शब्द-कार्ड
  static const List<AbhyasTanweenWordItem> items = <AbhyasTanweenWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasTanweenWordItem(
      id: 'adan',
      arabic: 'عَادًا',
      hindiReading: 'आदन',
      englishReading: '\'Adan',
    ),
    AbhyasTanweenWordItem(
      id: 'sawin',
      arabic: 'سَوْءٍ',
      hindiReading: 'सौइन',
      englishReading: 'Saw\'in',
    ),
    AbhyasTanweenWordItem(
      id: 'qaribu',
      arabic: 'قَرِيبُ',
      hindiReading: 'क़रीबु',
      englishReading: 'Qaribu',
    ),

    // Row 2 (RTL: right to left)
    AbhyasTanweenWordItem(
      id: 'faman',
      arabic: 'فَمَنْ',
      hindiReading: 'फ़मन',
      englishReading: 'Faman',
    ),
    AbhyasTanweenWordItem(
      id: 'adhimu',
      arabic: 'عَظِيمُ',
      hindiReading: 'अज़ीमु',
      englishReading: '\'Adhimu',
    ),
    AbhyasTanweenWordItem(
      id: 'kun',
      arabic: 'كُنْ',
      hindiReading: 'कुन',
      englishReading: 'Kun',
    ),

    // Row 3 (RTL: right to left)
    AbhyasTanweenWordItem(
      id: 'maradu',
      arabic: 'مَرَضُ',
      hindiReading: 'मरदु',
      englishReading: 'Maradu',
    ),
    AbhyasTanweenWordItem(
      id: 'rasulu',
      arabic: 'رَسُولُ',
      hindiReading: 'रसूलु',
      englishReading: 'Rasulu',
    ),
    AbhyasTanweenWordItem(
      id: 'shaian',
      arabic: 'شَيْئًا',
      hindiReading: 'शैअन',
      englishReading: 'Shai\'an',
    ),

    // Row 4 (RTL: right to left)
    AbhyasTanweenWordItem(
      id: 'ghishawatu',
      arabic: 'غِشَاوَةُ',
      hindiReading: 'ग़िशावतु',
      englishReading: 'Ghishawatu',
    ),
    AbhyasTanweenWordItem(
      id: 'ghasiqin',
      arabic: 'غَاسِقٍ',
      hindiReading: 'ग़ासिक़िन',
      englishReading: 'Ghasiqin',
    ),
    AbhyasTanweenWordItem(
      id: 'hudan',
      arabic: 'هُدًى',
      hindiReading: 'हुदन',
      englishReading: 'Hudan',
    ),
  ];
}
