enum MatraPosition {
  above('ऊपर'),
  below('नीचे');

  final String hindiLabel;
  const MatraPosition(this.hindiLabel);
}

class MatraItem {
  final String id;
  final String hindiName;
  final String englishName;
  final String arabicMark;
  final MatraPosition position;
  final String hindiNote;

  const MatraItem({
    required this.id,
    required this.hindiName,
    required this.englishName,
    required this.arabicMark,
    required this.position,
    required this.hindiNote,
  });
}

class MatrayenData {
  static const String topNoteHindi =
      'नोट: “ज़ेर”, “दो ज़ेर” और “खड़ा ज़ेर” हर्फ़ के नीचे होते हैं। बाकी की मात्राएँ हर्फ़ के ऊपर होती हैं।';

  static const String topNoteEnglish =
      'Note: Zer, Do Zer, and Khada Zer appear below the letter. All other marks appear above the letter.';

  static const List<MatraItem> items = <MatraItem>[
    MatraItem(
      id: 'zabar',
      hindiName: 'ज़बर',
      englishName: 'Zabar',
      arabicMark: '\u064E',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'do_zabar',
      hindiName: 'दो ज़बर ऊपर',
      englishName: 'Do Zabar',
      arabicMark: '\u064B',
      position: MatraPosition.above,
      hindiNote: 'दो ज़बर ऊपर',
    ),
    MatraItem(
      id: 'pesh',
      hindiName: 'पेश',
      englishName: 'Pesh',
      arabicMark: '\u064F',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'zer',
      hindiName: 'ज़ेर',
      englishName: 'Zer',
      arabicMark: '\u0650',
      position: MatraPosition.below,
      hindiNote: 'हर्फ़ के नीचे',
    ),
    MatraItem(
      id: 'khada_zabar',
      hindiName: 'खड़ा ज़बर ऊपर',
      englishName: 'Khada Zabar',
      arabicMark: '\u0670',
      position: MatraPosition.above,
      hindiNote: 'खड़ा ज़बर ऊपर',
    ),
    MatraItem(
      id: 'do_pesh',
      hindiName: 'दो पेश',
      englishName: 'Do Pesh',
      arabicMark: '\u064C',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'do_zer',
      hindiName: 'दो ज़ेर नीचे',
      englishName: 'Do Zer',
      arabicMark: '\u064D',
      position: MatraPosition.below,
      hindiNote: 'दो ज़ेर नीचे',
    ),
    MatraItem(
      id: 'jazm',
      hindiName: 'जज़म',
      englishName: 'Jazm',
      arabicMark: '\u0652',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'ulta_pesh',
      hindiName: 'उल्टा पेश',
      englishName: 'Ulta Pesh',
      arabicMark: '\u0657',
      position: MatraPosition.above,
      hindiNote: 'उल्टा पेश ऊपर',
    ),
    MatraItem(
      id: 'khada_zer',
      hindiName: 'खड़ा ज़ेर नीचे',
      englishName: 'Khada Zer',
      arabicMark: '\u0656',
      position: MatraPosition.below,
      hindiNote: 'खड़ा ज़ेर नीचे',
    ),
    MatraItem(
      id: 'madd',
      hindiName: 'मद',
      englishName: 'Madd',
      arabicMark: '\u0653',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'badi_madd',
      hindiName: 'बडी मद',
      englishName: 'Badi Madd',
      arabicMark: '\u0653',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'tashdeed',
      hindiName: 'तश्दीद',
      englishName: 'Tashdeed',
      arabicMark: '\u0651',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
  ];
}
enum MatraPosition {
  above('ऊपर'),
  below('नीचे');

  final String hindiLabel;
  const MatraPosition(this.hindiLabel);
}

class MatraItem {
  final String id;
  final String hindiName;
  final String englishName;
  final String arabicMark;
  final MatraPosition position;
  final String hindiNote;

  const MatraItem({
    required this.id,
    required this.hindiName,
    required this.englishName,
    required this.arabicMark,
    required this.position,
    required this.hindiNote,
  });
}

class MatrayenData {
  static const String topNoteHindi =
      'नोट: “ज़ेर”, “दो ज़ेर” और “खड़ा ज़ेर” हर्फ़ के नीचे होते हैं। बाकी की मात्राएँ हर्फ़ के ऊपर होती हैं।';

  static const String topNoteEnglish =
      'Note: Zer, Do Zer, and Khada Zer appear below the letter. All other marks appear above the letter.';

  static const List<MatraItem> items = <MatraItem>[
    MatraItem(
      id: 'zabar',
      hindiName: 'ज़बर',
      englishName: 'Zabar',
      arabicMark: '\u064E',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'do_zabar',
      hindiName: 'दो ज़बर ऊपर',
      englishName: 'Do Zabar',
      arabicMark: '\u064B',
      position: MatraPosition.above,
      hindiNote: 'दो ज़बर ऊपर',
    ),
    MatraItem(
      id: 'pesh',
      hindiName: 'पेश',
      englishName: 'Pesh',
      arabicMark: '\u064F',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'zer',
      hindiName: 'ज़ेर',
      englishName: 'Zer',
      arabicMark: '\u0650',
      position: MatraPosition.below,
      hindiNote: 'हर्फ़ के नीचे',
    ),
    MatraItem(
      id: 'khada_zabar',
      hindiName: 'खड़ा ज़बर ऊपर',
      englishName: 'Khada Zabar',
      arabicMark: '\u0670',
      position: MatraPosition.above,
      hindiNote: 'खड़ा ज़बर ऊपर',
    ),
    MatraItem(
      id: 'do_pesh',
      hindiName: 'दो पेश',
      englishName: 'Do Pesh',
      arabicMark: '\u064C',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'do_zer',
      hindiName: 'दो ज़ेर नीचे',
      englishName: 'Do Zer',
      arabicMark: '\u064D',
      position: MatraPosition.below,
      hindiNote: 'दो ज़ेर नीचे',
    ),
    MatraItem(
      id: 'jazm',
      hindiName: 'जज़म',
      englishName: 'Jazm',
      arabicMark: '\u0652',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'ulta_pesh',
      hindiName: 'उल्टा पेश',
      englishName: 'Ulta Pesh',
      arabicMark: '\u0657',
      position: MatraPosition.above,
      hindiNote: 'उल्टा पेश ऊपर',
    ),
    MatraItem(
      id: 'khada_zer',
      hindiName: 'खड़ा ज़ेर नीचे',
      englishName: 'Khada Zer',
      arabicMark: '\u0656',
      position: MatraPosition.below,
      hindiNote: 'खड़ा ज़ेर नीचे',
    ),
    MatraItem(
      id: 'madd',
      hindiName: 'मद',
      englishName: 'Madd',
      arabicMark: '\u0653',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'badi_madd',
      hindiName: 'बडी मद',
      englishName: 'Badi Madd',
      arabicMark: '\u0653',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
    MatraItem(
      id: 'tashdeed',
      hindiName: 'तश्दीद',
      englishName: 'Tashdeed',
      arabicMark: '\u0651',
      position: MatraPosition.above,
      hindiNote: 'हर्फ़ के ऊपर',
    ),
  ];
}
