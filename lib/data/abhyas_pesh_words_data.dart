class AbhyasPeshWordItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasStar;

  const AbhyasPeshWordItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    this.hasStar = false,
  });
}

class AbhyasPeshHijjeNote {
  final String title;
  final String hindiRule;
  final String englishRule;

  const AbhyasPeshHijjeNote({
    required this.title,
    required this.hindiRule,
    required this.englishRule,
  });
}

class AbhyasPeshWordsData {
  // बीच वाले 'हिज्जे' बॉक्स का डेटा
  static const AbhyasPeshHijjeNote hijjeNote = AbhyasPeshHijjeNote(
    title: 'हिज्जे',
    hindiRule:
        'रा पेश रू - पेश को थोड़ा भी ना खींचे और मज्हूल भी ना होने दे। - सीन पेश सु - रुसु - लाम पेश लू - रुसुलु',
    englishRule:
        'Ra Pesh Ru - do not stretch Pesh or make it majhool. - Seen Pesh Su - Rusu - Lam Pesh Lu - Rusulu',
  );

  // दाएँ से बाएँ (RTL) क्रम में सभी 12 शब्द-कार्ड
  static const List<AbhyasPeshWordItem> items = <AbhyasPeshWordItem>[
    // Row 1 (RTL: right to left)
    AbhyasPeshWordItem(
      id: 'rusulu',
      arabic: 'رُسُلُ',
      hindiReading: 'रुसुलु',
      englishReading: 'Rusulu',
      hasStar: true,
    ),
    AbhyasPeshWordItem(
      id: 'sudusu',
      arabic: 'سُدُسُ',
      hindiReading: 'सुदुसु',
      englishReading: 'Sudusu',
    ),
    AbhyasPeshWordItem(
      id: 'fuqida',
      arabic: 'فُقِدَ',
      hindiReading: 'फ़ुक़िदा',
      englishReading: 'Fuqida',
    ),
    AbhyasPeshWordItem(
      id: 'qutila',
      arabic: 'قُتِلَ',
      hindiReading: 'क़ुतिला',
      englishReading: 'Qutila',
    ),

    // Row 2 (RTL: right to left)
    AbhyasPeshWordItem(
      id: 'nukisa',
      arabic: 'نُكِسَ',
      hindiReading: 'नुकिसा',
      englishReading: 'Nukisa',
    ),
    AbhyasPeshWordItem(
      id: 'karuma',
      arabic: 'كَرُمَ',
      hindiReading: 'करुमा',
      englishReading: 'Karuma',
    ),
    AbhyasPeshWordItem(
      id: 'ulima',
      arabic: 'عُلِمَ',
      hindiReading: 'उलिमा',
      englishReading: '\'Ulima',
    ),
    AbhyasPeshWordItem(
      id: 'hudiya',
      arabic: 'هُدِىَ',
      hindiReading: 'हुदिया',
      englishReading: 'Hudiya',
    ),

    // Row 3 (RTL: right to left)
    AbhyasPeshWordItem(
      id: 'suhufu',
      arabic: 'صُحُفُ',
      hindiReading: 'सुहुफ़ु',
      englishReading: 'Suhufu',
    ),
    AbhyasPeshWordItem(
      id: 'wusia',
      arabic: 'وُسِعَ',
      hindiReading: 'वुसिअ',
      englishReading: 'Wusi\'a',
    ),
    AbhyasPeshWordItem(
      id: 'qudira',
      arabic: 'قُدِرَ',
      hindiReading: 'क़ुदिरा',
      englishReading: 'Qudira',
    ),
    AbhyasPeshWordItem(
      id: 'nusira',
      arabic: 'نُصِرَ',
      hindiReading: 'नुसिरा',
      englishReading: 'Nusira',
    ),
  ];
}
