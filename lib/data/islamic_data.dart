class QaidaLetterItem {
  final String id;
  final String arabic;
  final String hindiName;
  final String englishName;
  final String tipHindi;
  final String tipEnglish;

  const QaidaLetterItem({
    required this.id,
    required this.arabic,
    required this.hindiName,
    required this.englishName,
    required this.tipHindi,
    required this.tipEnglish,
  });
}

class IslamicData {
  static const List<QaidaLetterItem> bigLetters = <QaidaLetterItem>[
    QaidaLetterItem(
      id: 'alif',
      arabic: 'ا',
      hindiName: 'अलिफ़',
      englishName: 'Alif',
      tipHindi: 'मुँह खोलकर साफ़ आवाज़ निकालें; खींचें नहीं।',
      tipEnglish: 'Pronounce with an open mouth clearly without stretching.',
    ),
    QaidaLetterItem(
      id: 'ba',
      arabic: 'ب',
      hindiName: 'बा',
      englishName: 'Ba',
      tipHindi: 'दोनों होंठ मिलाकर हल्का दबाव देकर "बा" बोलें।',
      tipEnglish: 'Bring both lips together lightly and say "Ba".',
    ),
    QaidaLetterItem(
      id: 'ta',
      arabic: 'ت',
      hindiName: 'ता',
      englishName: 'Ta',
      tipHindi: 'ज़बान की नोक ऊपर के दाँतों की जड़ से लगाकर "ता" बोलें।',
      tipEnglish: 'Touch the tip of the tongue to the base of upper front teeth.',
    ),
    QaidaLetterItem(
      id: 'tha',
      arabic: 'ث',
      hindiName: 'सा',
      englishName: 'Tha',
      tipHindi: 'ज़बान की नोक को दाँतों के बीच हल्का बाहर निकालकर सीटी/झटके बिना बोलें।',
      tipEnglish: 'Place the tongue tip lightly between the teeth softly.',
    ),
    QaidaLetterItem(
      id: 'jeem',
      arabic: 'ج',
      hindiName: 'जीम',
      englishName: 'Jim',
      tipHindi: 'ज़बान के बीच का हिस्सा तालू से लगाकर "जीम" बोलें।',
      tipEnglish: 'Touch the middle of the tongue to the hard palate.',
    ),
    QaidaLetterItem(
      id: 'ha_soft',
      arabic: 'ح',
      hindiName: 'हा',
      englishName: 'Ha (Throat)',
      tipHindi: 'गले (हल्क़) के बीच से साफ़ "हा" की आवाज़ निकालें।',
      tipEnglish: 'Pronounce from the middle of the throat clearly.',
    ),
    QaidaLetterItem(
      id: 'kha',
      arabic: 'خ',
      hindiName: 'ख़ा',
      englishName: 'Kha',
      tipHindi: 'गले के ऊपरी हिस्से से हल्की खुरदुरी आवाज़ में "ख़ा" बोलें।',
      tipEnglish: 'Pronounce from the upper throat with a clear sound.',
    ),
  ];
}
