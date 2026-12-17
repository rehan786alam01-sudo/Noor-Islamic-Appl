enum IdghamYaWawLetter {
  ya,
  waw,
}

enum IdghamYaWawSourceType {
  noonSakin,
  tanween,
}

class IdghamYaWawItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final IdghamYaWawLetter targetLetter;
  final IdghamYaWawSourceType sourceType;
  final String noteHindi;
  final String noteEnglish;

  const IdghamYaWawItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.targetLetter,
    required this.sourceType,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class IdghamYaWawSection {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String ruleNoteHindi;
  final String ruleNoteEnglish;
  final IdghamYaWawLetter targetLetter;
  final List<IdghamYaWawItem> items;

  const IdghamYaWawSection({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.ruleNoteHindi,
    required this.ruleNoteEnglish,
    required this.targetLetter,
    required this.items,
  });
}

class IdghamYaWawData {
  static const String pageNumberLabel = '110';

  // स्क्रीनशॉट (1000197440.jpg / पेज 110) के अनुसार इदगाम या और इदगाम वाव के उदाहरण
  static const List<IdghamYaWawSection> sections = <IdghamYaWawSection>[
    IdghamYaWawSection(
      id: 'idgham_ya',
      titleHindi: 'इदगाम या',
      titleEnglish: 'Idgham Ya (Assimilation into Ya with Ghunnah)',
      ruleNoteHindi:
          'जब नून साकिन (نْ) या तनवीन के बाद या (ي / ى) आए तो गुन्ना के साथ या में मिलाकर पढ़ा जाता है (इदगामे नाकिस)।',
      ruleNoteEnglish:
          'When Noon Sakin or Tanween is followed by Ya (ي / ى), assimilate into Ya with nasal ghunnah (Idgham Naqis).',
      targetLetter: IdghamYaWawLetter.ya,
      items: <IdghamYaWawItem>[
        // Row 1 (RTL: right to left)
        IdghamYaWawItem(
          id: 'iy_r1_an_yu_ta',
          arabic: 'اَنْ يُؤْتٰى',
          hindiReading: 'अय्युअता',
          englishReading: 'Ay-yu\'ta',
          targetLetter: IdghamYaWawLetter.ya,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'اَنْ के नून साकिन के बाद يُؤْتٰى का या (يُ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in An is followed by Ya (يُ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iy_r1_man_ya_mal',
          arabic: 'مَنْ يَّعْمَلْ',
          hindiReading: 'मय्यअमल',
          englishReading: 'May-ya\'mal',
          targetLetter: IdghamYaWawLetter.ya,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'مَنْ के नून साकिन के बाद يَّعْمَلْ का या (يَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Man is followed by Ya (يَّ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iy_r1_min_yawmin',
          arabic: 'مِنْ يَّوْمٍ',
          hindiReading: 'मिय्यौमिन',
          englishReading: 'Miy-yawmin',
          targetLetter: IdghamYaWawLetter.ya,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद يَّوْمٍ का या (يَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Min is followed by Ya (يَّ); merge with ghunnah.',
        ),

        // Row 2 (RTL: right to left)
        IdghamYaWawItem(
          id: 'iy_r2_man_yaqulu',
          arabic: 'مَنْ يَّقُولُ',
          hindiReading: 'मय्यक़ूलु',
          englishReading: 'May-yaqulu',
          targetLetter: IdghamYaWawLetter.ya,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'مَنْ के नून साकिन के बाद يَّقُولُ का या (يَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Man is followed by Ya (يَّ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iy_r2_wujuhun_yawma_idhin',
          arabic: 'وُجُوهٌ يَّوْمَئِذٍ',
          hindiReading: 'वुजूहुय्यौमइज़िन',
          englishReading: 'Wujuhuy-yawma\'idhin',
          targetLetter: IdghamYaWawLetter.ya,
          sourceType: IdghamYaWawSourceType.tanween,
          noteHindi: 'وُجُوهٌ के दो पेश (तनवीन) के बाद يَّوْمَئِذٍ का या (يَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Wujuhun is followed by Ya (يَّ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iy_r2_an_yasha_a',
          arabic: 'اَنْ يَّشَاءَ',
          hindiReading: 'अय्यशाअ',
          englishReading: 'Ay-yasha\'a',
          targetLetter: IdghamYaWawLetter.ya,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'اَنْ के नून साकिन के बाद يَّشَاءَ का या (يَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in An is followed by Ya (يَّ); merge with ghunnah.',
        ),
      ],
    ),

    IdghamYaWawSection(
      id: 'idgham_waw',
      titleHindi: 'इदगाम वाव',
      titleEnglish: 'Idgham Waw (Assimilation into Waw with Ghunnah)',
      ruleNoteHindi:
          'जब नून साकिन (نْ) या तनवीन के बाद वाव (و) आए तो गुन्ना के साथ वाव में मिलाकर पढ़ा जाता है (इदगामे नाकिस)।',
      ruleNoteEnglish:
          'When Noon Sakin or Tanween is followed by Waw (و), assimilate into Waw with nasal ghunnah (Idgham Naqis).',
      targetLetter: IdghamYaWawLetter.waw,
      items: <IdghamYaWawItem>[
        // Row 1 (RTL: right to left)
        IdghamYaWawItem(
          id: 'iw_r1_ilahan_wahidan',
          arabic: 'اِلٰهًا وَّاحِدًا',
          hindiReading: 'इलाह़व्वाहिदन',
          englishReading: 'Ilahaw-wahidan',
          targetLetter: IdghamYaWawLetter.waw,
          sourceType: IdghamYaWawSourceType.tanween,
          noteHindi: 'اِلٰهًا के दो ज़बर (तनवीन) के बाद وَّاحِدًا का वाव (وَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Ilahan is followed by Waw (وَّ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iw_r1_rahimun_wadudun',
          arabic: 'رَحِيمٌ وَّدُودٌ',
          hindiReading: 'रह़ीमुव्वदूदुन्',
          englishReading: 'Rahimuw-wadudun',
          targetLetter: IdghamYaWawLetter.waw,
          sourceType: IdghamYaWawSourceType.tanween,
          noteHindi: 'رَحِيمٌ के दो पेश (तनवीन) के बाद وَّدُودٌ का वाव (وَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Rahimun is followed by Waw (وَّ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iw_r1_in_wahabat',
          arabic: 'اِنْ وَّهَبَتْ',
          hindiReading: 'इव्वह़बत',
          englishReading: 'Iw-wahabat',
          targetLetter: IdghamYaWawLetter.waw,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'اِنْ के नून साकिन के बाद وَّهَبَتْ का वाव (وَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in In is followed by Waw (وَّ); merge with ghunnah.',
        ),

        // Row 2 (RTL: right to left)
        IdghamYaWawItem(
          id: 'iw_r2_min_wara_ihim',
          arabic: 'مِنْ وَّرَائِهِمْ',
          hindiReading: 'मिव्वराइह़िम',
          englishReading: 'Miw-wara\'ihim',
          targetLetter: IdghamYaWawLetter.waw,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद وَّرَائِهِمْ का वाव (وَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Min is followed by Waw (وَّ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iw_r2_jannatin_wa_uyunin',
          arabic: 'جَنَّتٍ وَّعُيُونٍ',
          hindiReading: 'जन्नतिव्वउयूनिन',
          englishReading: 'Jannatiw-wa\'uyunin',
          targetLetter: IdghamYaWawLetter.waw,
          sourceType: IdghamYaWawSourceType.tanween,
          noteHindi: 'جَنَّتٍ के दो ज़ेर (तनवीन) के बाद وَّعُيُونٍ का वाव (وَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Jannatin is followed by Waw (وَّ); merge with ghunnah.',
        ),
        IdghamYaWawItem(
          id: 'iw_r2_man_wa_ada',
          arabic: 'مَنْ وَّعَدَ',
          hindiReading: 'मव्वअदा',
          englishReading: 'Maw-wa\'ada',
          targetLetter: IdghamYaWawLetter.waw,
          sourceType: IdghamYaWawSourceType.noonSakin,
          noteHindi: 'مَنْ के नून साकिन के बाद وَّعَدَ का वाव (وَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Man is followed by Waw (وَّ); merge with ghunnah.',
        ),
      ],
    ),
  ];
}
