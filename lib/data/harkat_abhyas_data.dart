class HarkatAbhyasItem {
  final String id;
  final String markSymbol;
  final String position; // 'above' या 'below'
  final String hindiName;
  final String englishName;

  const HarkatAbhyasItem({
    required this.id,
    required this.markSymbol,
    required this.position,
    required this.hindiName,
    required this.englishName,
  });
}

class HarkatAbhyasData {
  // स्क्रीनशॉट के क्रम के हिसाब से हरकात व निशानों की सूची
  static const List<HarkatAbhyasItem> items = <HarkatAbhyasItem>[
    // Row 1 (RTL: right to left)
    HarkatAbhyasItem(
      id: 'khada_zabar',
      markSymbol: 'ٰ',
      position: 'above',
      hindiName: 'खड़ा ज़बर',
      englishName: 'Khada Zabar',
    ),
    HarkatAbhyasItem(
      id: 'do_zabar',
      markSymbol: 'ً',
      position: 'above',
      hindiName: 'दो ज़बर',
      englishName: 'Do Zabar (Tanween Fath)',
    ),
    HarkatAbhyasItem(
      id: 'zabar',
      markSymbol: 'َ',
      position: 'above',
      hindiName: 'ज़बर',
      englishName: 'Zabar (Fatha)',
    ),

    // Row 2 (RTL: right to left)
    HarkatAbhyasItem(
      id: 'zer',
      markSymbol: 'ِ',
      position: 'below',
      hindiName: 'ज़ेर',
      englishName: 'Zer (Kasra)',
    ),
    HarkatAbhyasItem(
      id: 'tashdeed',
      markSymbol: 'ّ',
      position: 'above',
      hindiName: 'तशदीद',
      englishName: 'Tashdeed (Shadda)',
    ),
    HarkatAbhyasItem(
      id: 'madd',
      markSymbol: 'ٓ',
      position: 'above',
      hindiName: 'मद',
      englishName: 'Madd',
    ),

    // Row 3 (RTL: right to left)
    HarkatAbhyasItem(
      id: 'pesh',
      markSymbol: 'ُ',
      position: 'above',
      hindiName: 'पेश',
      englishName: 'Pesh (Damma)',
    ),
    HarkatAbhyasItem(
      id: 'do_pesh',
      markSymbol: 'ٌ',
      position: 'above',
      hindiName: 'दो पेश',
      englishName: 'Do Pesh (Tanween Damm)',
    ),
    HarkatAbhyasItem(
      id: 'ulta_pesh',
      markSymbol: 'ٗ',
      position: 'above',
      hindiName: 'उल्टा पेश',
      englishName: 'Ulta Pesh',
    ),

    // Row 4 (RTL: right to left)
    HarkatAbhyasItem(
      id: 'do_zer',
      markSymbol: 'ٍ',
      position: 'below',
      hindiName: 'दो ज़ेर',
      englishName: 'Do Zer (Tanween Kasr)',
    ),
    HarkatAbhyasItem(
      id: 'khada_zer',
      markSymbol: 'ٖ',
      position: 'below',
      hindiName: 'खड़ा ज़ेर',
      englishName: 'Khada Zer',
    ),
    HarkatAbhyasItem(
      id: 'jazm',
      markSymbol: 'ْ',
      position: 'above',
      hindiName: 'जज़्म / सुकून',
      englishName: 'Jazm / Sukoon',
    ),

    // Row 5 (Bottom center item)
    HarkatAbhyasItem(
      id: 'waqf_mark',
      markSymbol: 'ۖ',
      position: 'above',
      hindiName: 'वक़्फ़ / ठहराव निशान',
      englishName: 'Waqf / Pause Mark',
    ),
  ];
}
