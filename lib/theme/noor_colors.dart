import 'package:flutter/material.dart';

class NoorColors {
  NoorColors._();

  static const Color paperCream = Color(0xFFFF7F4D8);
  static const Color softCardCream = Color(0xFFFFFFF9DF);
  static const Color headerMint = Color(0xFFDD8EFEA);
  static const Color badgeTeal = Color(0xFF1F7A6E);
  static const Color accentGold = Color(0xFFD4A017);
  static const Color inkDark = Color(0xFF1B2624);

  // सैंपल स्क्रीनशॉट के हिसाब से रंगीन हुरूफ़ पैलेट
  static const List<Color> letterPalette = <Color>[
    Color(0xFFE91E9C), // गुलाबी (अलिफ़ / फ़ा / ग़ैन)
    Color(0xFFD91E18), // लाल (बा / क़ाफ़ / नून)
    Color(0xFF1428A0), // गहरा नीला (ता / शीन / वाव)
    Color(0xFF0E8A38), // हरा (सा / द्वाद / काफ़)
    Color(0xFF1B6CA8), // आसमानी-नीला (जीम / ज़ाल / ऐन)
    Color(0xFFF39C12), // संतरा (हा / ज़ा / ज़ो)
    Color(0xFF0099CC), // फ़िरोज़ी (ख़ा / मीम)
    Color(0xFF8E0E1C), // मैरून (सीन / लाम)
    Color(0xFF111111), // काला (तो)
  ];

  static Color colorForIndex(int index) {
    if (letterPalette.isEmpty) return inkDark;
    return letterPalette[index.abs() % letterPalette.length];
  }
}
