class AbhyasWordLine {
  final String id;
  final String arabic;
  final String hindiHint;
  final String englishHint;

  const AbhyasWordLine({
    required this.id,
    required this.arabic,
    required this.hindiHint,
    required this.englishHint,
  });
}

class AbhyasWordsData {
  static const List<AbhyasWordLine> lines = <AbhyasWordLine>[
    AbhyasWordLine(
      id: 'line_1',
      arabic: 'اياك ❖ نستعين ❖ وماٰيد',
      hindiHint: 'इय्याका • नस्तईनु • वमाइद',
      englishHint: 'Iyyaka • Nasta\'een • Wama\'id',
    ),
    AbhyasWordLine(
      id: 'line_2',
      arabic: 'ريك ❖ لعله ❖ او يزكر',
      hindiHint: 'रिक • लअल्लहू • औ यज़्ज़क्कर',
      englishHint: 'Rik • La\'allahu • Aw Yazzakkar',
    ),
    AbhyasWordLine(
      id: 'line_3',
      arabic: 'فتنفعه ❖ الذكرى',
      hindiHint: 'फ़तनफ़अहू • अज़-ज़िकरा',
      englishHint: 'Fatanfa\'ahu • Adh-Dhikra',
    ),
    AbhyasWordLine(
      id: 'line_4',
      arabic: 'الله ❖ فسيكفيكهم',
      hindiHint: 'अल्लाहु • फ़सयकफ़ीकहुम',
      englishHint: 'Allahu • Fasayakfeekahum',
    ),
    AbhyasWordLine(
      id: 'line_5',
      arabic: 'قبلتهم ❖ مستقيم',
      hindiHint: 'क़िब्लतहुम • मुस्तक़ीम',
      englishHint: 'Qiblatuhum • Mustaqeem',
    ),
    AbhyasWordLine(
      id: 'line_6',
      arabic: 'بحجارة ❖ من सجيل',
      hindiHint: 'बिहिजारतिन • मिन सिज्जील',
      englishHint: 'Bihijaratin • Min Sijjeel',
    ),
    AbhyasWordLine(
      id: 'line_7',
      arabic: 'كعصف ❖ فجعلهم',
      hindiHint: 'कअस्फिन • फ़जअलहुम',
      englishHint: 'Ka\'asfin • Faja\'alahum',
    ),
    AbhyasWordLine(
      id: 'line_8',
      arabic: 'مأكول❖ يزكى❖لتنبئن',
      hindiHint: 'मअकूल • यज़्का • लतुनब्बिउन्ना',
      englishHint: 'Ma\'kool • Yazka • Latunabbi\'unna',
    ),
  ];
}
