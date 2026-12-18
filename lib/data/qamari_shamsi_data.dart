enum LamRuleType {
  qamari,
  shamsi,
}

class QamariShamsiItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final LamRuleType ruleType;

  const QamariShamsiItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.ruleType,
  });
}

class QamariShamsiSection {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String ruleNoteHindi;
  final String ruleNoteEnglish;
  final LamRuleType ruleType;
  final List<QamariShamsiItem> items;

  const QamariShamsiSection({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.ruleNoteHindi,
    required this.ruleNoteEnglish,
    required this.ruleType,
    required this.items,
  });
}

class QamariShamsiData {
  static const String pageNumberLabel = '89';

  // स्क्रीनशॉट (1797531218020.jpeg / पेज 89) के अनुसार हुरूफ़े कमरी और हुरूफ़े शम्सी के उदाहरण
  static const List<QamariShamsiSection> sections = <QamariShamsiSection>[
    QamariShamsiSection(
      id: 'hurufe_qamari',
      titleHindi: 'हुरूफ़े कमरी',
      titleEnglish: 'Hurufe Qamari (Moon Letters)',
      ruleNoteHindi:
          'जब अलिफ़-लाम (ال) के बाद हुरूफ़े कमरी आएँ तो लाम को साफ़ और ज़ाहिर करके पढ़ा जाता है।',
      ruleNoteEnglish:
          'When Alif-Lam (ال) precedes a Qamari letter, the Lam is pronounced clearly.',
      ruleType: LamRuleType.qamari,
      items: <QamariShamsiItem>[
        // Row 1 (RTL: right to left)
        QamariShamsiItem(
          id: 'q_r1_wal_qamari',
          arabic: 'وَالْقَمَرِ',
          hindiReading: 'वलक़मरि',
          englishReading: 'Wal Qamari',
          ruleType: LamRuleType.qamari,
        ),
        QamariShamsiItem(
          id: 'q_r1_wal_aqrabina',
          arabic: 'وَالْاَقْرَبِينَ',
          hindiReading: 'वलअक़रबीना',
          englishReading: 'Wal Aqrabina',
          ruleType: LamRuleType.qamari,
        ),

        // Row 2 (RTL: right to left)
        QamariShamsiItem(
          id: 'q_r2_mal_qariatu',
          arabic: 'مَا الْقَارِعَةُ',
          hindiReading: 'मलक़ारिअतु',
          englishReading: 'Mal Qari\'atu',
          ruleType: LamRuleType.qamari,
        ),
        QamariShamsiItem(
          id: 'q_r2_wal_yatama',
          arabic: 'وَالْيَتٰمٰى',
          hindiReading: 'वलयतामा',
          englishReading: 'Wal Yatama',
          ruleType: LamRuleType.qamari,
        ),

        // Row 3 (RTL: right to left)
        QamariShamsiItem(
          id: 'q_r3_humul_muflihuna',
          arabic: 'هُمُ الْمُفْلِحُونَ',
          hindiReading: 'हुमुलमुफ़लिह़ूना',
          englishReading: 'Humul Muflihuna',
          ruleType: LamRuleType.qamari,
        ),
      ],
    ),
  ];
}
