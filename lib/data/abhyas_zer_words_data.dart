class AbhyasZerWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasZerWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasZerWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasHijjeNote hijjeNote = AbhyasHijjeNote(
    title: 'हिज्जे',
    hindiRule:
        'हमज़ा ज़ेर इ - ज़ेर को थोड़ा भी ना खींचे और मज्हूल भी ना होने दे। बा ज़ेर बि - इबि - लाम ज़ेर लि - इबिलि',
    englishRule:
        'Hamza Zer I - do not stretch Zer or make it majhool. Ba Zer Bi - Ibi - Lam Zer Li - Ibili',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 16 शब्द-कार्ड
  static const List<AbhyasZerWordItem> items = <AbhyasZerWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasZerWordItem(
      id: 'ibili',
      arabic: 'اِبِلِ',
      hindiReading: 'इबिलि',
      englishReading: 'Ibili',
      hasStar: true,
    ),
    AbhyasZerWordItem(
      id: 'radifa',
      arabic: 'رَدِفَ',
      hindiReading: 'रदिफ़ा',
      englishReading: 'Radifa',
    ),
    AbhyasZerWordItem(
      id: 'hamida',
      arabic: 'حَمِدَ',
      hindiReading: 'हमिदा',
      englishReading: 'Hamida',
    ),
    AbhyasZerWordItem(
      id: 'shahida',
      arabic: 'شَهِدَ',
      hindiReading: 'शहिदा',
      englishReading: 'Shahida',
    ),

    // Row 2 (RTL: right to left)
    AbhyasZerWordItem(
      id: 'bakhila',
      arabic: 'بَخِلَ',
      hindiReading: 'बख़िला',
      englishReading: 'Bakhila',
    ),
    AbhyasZerWordItem(
      id: 'sakhira',
      arabic: 'سَخِرَ',
      hindiReading: 'सख़िरा',
      englishReading: 'Sakhira',
    ),
    AbhyasZerWordItem(
      id: 'rahima',
      arabic: 'رَحِمَ',
      hindiReading: 'रहिमा',
      englishReading: 'Rahima',
    ),
    AbhyasZerWordItem(
      id: 'laiba',
      arabic: 'لَعِبَ',
      hindiReading: 'लइबा',
      englishReading: 'La\'iba',
    ),

    // Row 3 (RTL: right to left)
    AbhyasZerWordItem(
      id: 'shariba',
      arabic: 'شَرِبَ',
      hindiReading: 'शरिबा',
      englishReading: 'Shariba',
    ),
    AbhyasZerWordItem(
      id: 'amila',
      arabic: 'عَمِلَ',
      hindiReading: 'अमिला',
      englishReading: '\'Amila',
    ),
    AbhyasZerWordItem(
      id: 'bariqa',
      arabic: 'بَرِقَ',
      hindiReading: 'बरिक़ा',
      englishReading: 'Bariqa',
    ),
    AbhyasZerWordItem(
      id: 'khatifa',
      arabic: 'خَطِفَ',
      hindiReading: 'ख़तिफ़ा',
      englishReading: 'Khatifa',
    ),

    // Row 4 (RTL: right to left)
    AbhyasZerWordItem(
      id: 'jazia',
      arabic: 'جَزِعَ',
      hindiReading: 'जज़िअ',
      englishReading: 'Jazi\'a',
    ),
    AbhyasZerWordItem(
      id: 'saqima',
      arabic: 'سَقِمَ',
      hindiReading: 'सक़िमा',
      englishReading: 'Saqima',
    ),
    AbhyasZerWordItem(
      id: 'ghashiya',
      arabic: 'غَشِىَ',
      hindiReading: 'ग़शिया',
      englishReading: 'Ghashiya',
    ),
    AbhyasZerWordItem(
      id: 'nasiya',
      arabic: 'نَسِىَ',
      hindiReading: 'नसिया',
      englishReading: 'Nasiya',
    ),
  ];
}
