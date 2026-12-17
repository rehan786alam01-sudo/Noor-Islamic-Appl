class AbhyasWawLeenWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasWawLeenWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasWawLeenHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasWawLeenHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasWawLeenWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasWawLeenHijjeNote hijjeNote = AbhyasWawLeenHijjeNote(
    title: 'हिज्जे',
    hindiRule: 'हमज़ा वाव ज़बर अउ - फ़ा ज़ेर फ़ी - अउफ़ी',
    englishRule: 'Hamza Waw Zabar Aw - Fa Zer Fi - Awfi',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 8 शब्द-कार्ड
  static const List<AbhyasWawLeenWordItem> items = <AbhyasWawLeenWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasWawLeenWordItem(
      id: 'awfi',
      arabic: 'اَوْفِ',
      hindiReading: 'अउफ़ि',
      englishReading: 'Awfi',
      hasStar: true,
    ),
    AbhyasWawLeenWordItem(
      id: 'hawla',
      arabic: 'حَوْلَ',
      hindiReading: 'हौला',
      englishReading: 'Hawla',
    ),
    AbhyasWawLeenWordItem(
      id: 'sawmu',
      arabic: 'صَوْمُ',
      hindiReading: 'सौमू',
      englishReading: 'Sawmu',
    ),
    AbhyasWawLeenWordItem(
      id: 'sawfa',
      arabic: 'سَوْفَ',
      hindiReading: 'सौफ़ा',
      englishReading: 'Sawfa',
    ),

    // Row 2 (RTL: right to left)
    AbhyasWawLeenWordItem(
      id: 'kawthara',
      arabic: 'كَوْثَرَ',
      hindiReading: 'कौसरा',
      englishReading: 'Kawthara',
    ),
    AbhyasWawLeenWordItem(
      id: 'sharawhu',
      arabic: 'شَرَوْهُ',
      hindiReading: 'शरौहू',
      englishReading: 'Sharawhu',
    ),
    AbhyasWawLeenWordItem(
      id: 'yaqwami',
      arabic: 'يَقْوَمِ',
      hindiReading: 'यक़्वमि',
      englishReading: 'Yaqwami',
    ),
    AbhyasWawLeenWordItem(
      id: 'mawdudatu',
      arabic: 'مَوْءُدَةُ',
      hindiReading: 'मौऊदतु',
      englishReading: 'Maw\'udatu',
    ),
  ];
}
