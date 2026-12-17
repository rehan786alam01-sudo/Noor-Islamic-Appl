class AbhyasWordCardItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;

  const AbhyasWordCardItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
  });
}

class AbhyasThreeLetterWordsData {
  // स्क्रीनशॉट के क्रम के हिसाब से दाएँ से बाएँ (RTL) कुल 8 शब्द-कार्ड
  static const List<AbhyasWordCardItem> items = <AbhyasWordCardItem>[
    // Row 1 (RTL: right to left)
    AbhyasWordCardItem(
      id: 'darasa',
      arabic: 'دَرَسَ',
      hindiReading: 'दरसा',
      englishReading: 'Darasa',
    ),
    AbhyasWordCardItem(
      id: 'wadaa',
      arabic: 'وَدَعَ',
      hindiReading: 'वदअ',
      englishReading: 'Wada\'a',
    ),
    AbhyasWordCardItem(
      id: 'abada',
      arabic: 'عَبَدَ',
      hindiReading: 'अबदा',
      englishReading: '\'Abada',
    ),

    // Row 2 (RTL: right to left)
    AbhyasWordCardItem(
      id: 'kasaba',
      arabic: 'كَسَبَ',
      hindiReading: 'कसभा',
      englishReading: 'Kasaba',
    ),
    AbhyasWordCardItem(
      id: 'dakhala',
      arabic: 'دَخَلَ',
      hindiReading: 'दख़ला',
      englishReading: 'Dakhala',
    ),

    // Row 3 (RTL: right to left)
    AbhyasWordCardItem(
      id: 'balagha',
      arabic: 'بَلَغَ',
      hindiReading: 'बलग़ा',
      englishReading: 'Balagha',
    ),
    AbhyasWordCardItem(
      id: 'wajada',
      arabic: 'وَجَدَ',
      hindiReading: 'वजदा',
      englishReading: 'Wajada',
    ),
    AbhyasWordCardItem(
      id: 'sajada',
      arabic: 'سَجَدَ',
      hindiReading: 'सजदा',
      englishReading: 'Sajada',
    ),
  ];
}
