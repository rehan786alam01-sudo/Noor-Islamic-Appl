class Takhti6MashqPart3Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;

  const Takhti6MashqPart3Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
  });
}

class Takhti6MashqPart3Data {
  static const String takhtiTitleHindi = '6 तख़्ती नम्बर';
  static const String takhtiTitleEnglish = 'Takhti Number 6';

  static const String subTitleHindi = 'मस्क हराकात, हुरूफ़े मद्दह, हुरूफ़े लीन (भाग 3)';
  static const String subTitleEnglish =
      'Practice of Harakat, Hurufe Maddah, Hurufe Leen (Part 3)';

  // स्क्रीनशॉट (1797529765574.jpeg / पेज 61) के अनुसार सभी 5 वाक्यांश
  static const List<Takhti6MashqPart3Item> items = <Takhti6MashqPart3Item>[
    Takhti6MashqPart3Item(
      id: 'p3_kayfa_faala',
      arabic: 'كَيْفَ فَعَلَ',
      hindiReading: 'कैफ़ फ़अला',
      englishReading: 'Kayfa Fa\'ala',
    ),
    Takhti6MashqPart3Item(
      id: 'p3_wa_liya_dini',
      arabic: 'وَلِيَ دِينِ',
      hindiReading: 'वलिया दीनि',
      englishReading: 'Wa Liya Dini',
    ),
    Takhti6MashqPart3Item(
      id: 'p3_awha_laha',
      arabic: 'اَوْحٰى لَهَا',
      hindiReading: 'अउह़ा लह़ा',
      englishReading: 'Awha Laha',
    ),
    Takhti6MashqPart3Item(
      id: 'p3_bima_yuwuna',
      arabic: 'بِمَا يُوعُونَ',
      hindiReading: 'बिमा यूसूना',
      englishReading: 'Bima Yuwuna',
    ),
    Takhti6MashqPart3Item(
      id: 'p3_wa_turi_sinina',
      arabic: 'وَطُورِ سِينِينَ',
      hindiReading: 'वतूरि सीनीना',
      englishReading: 'Wa Turi Sinina',
    ),
  ];
}
