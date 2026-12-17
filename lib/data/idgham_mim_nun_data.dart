enum IdghamMimNunLetter {
  mim,
  nun,
}

enum IdghamMimNunSourceType {
  noonSakin,
  tanween,
}

class IdghamMimNunItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final IdghamMimNunLetter targetLetter;
  final IdghamMimNunSourceType sourceType;
  final String noteHindi;
  final String noteEnglish;

  const IdghamMimNunItem({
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

class IdghamMimNunSection {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String ruleNoteHindi;
  final String ruleNoteEnglish;
  final IdghamMimNunLetter targetLetter;
  final List<IdghamMimNunItem> items;

  const IdghamMimNunSection({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.ruleNoteHindi,
    required this.ruleNoteEnglish,
    required this.targetLetter,
    required this.items,
  });
}

class IdghamMimNunData {
  static const String pageNumberLabel = '111';

  // स्क्रीनशॉट (1000197442.jpg / पेज 111) के अनुसार इदगाम मीम और इदगाम नून के उदाहरण
  static const List<IdghamMimNunSection> sections = <IdghamMimNunSection>[
    IdghamMimNunSection(
      id: 'idgham_mim',
      titleHindi: 'इदगाम मीम',
      titleEnglish: 'Idgham Mim (Assimilation into Mim with Ghunnah)',
      ruleNoteHindi:
          'जब नून साकिन (نْ) या तनवीन के बाद मीम (م) आए तो गुन्ना के साथ मीम में मिलाकर पढ़ा जाता है (इदगामे कामिल)।',
      ruleNoteEnglish:
          'When Noon Sakin or Tanween is followed by Mim (م), assimilate into Mim with nasal ghunnah (Idgham Kamil).',
      targetLetter: IdghamMimNunLetter.mim,
      items: <IdghamMimNunItem>[
        // Row 1 (RTL: right to left)
        IdghamMimNunItem(
          id: 'im_r1_rasulun_minallahi',
          arabic: 'رَسُولٌ مِّنَ اللّٰهِ',
          hindiReading: 'रसूलुम मिनल्लाहि',
          englishReading: 'Rasulum-minallahi',
          targetLetter: IdghamMimNunLetter.mim,
          sourceType: IdghamMimNunSourceType.tanween,
          noteHindi: 'رَسُولٌ के दो पेश (तनवीन) के बाद مِّنَ का मीम (مِّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Rasulun is followed by Mim (مِّ); merge with ghunnah.',
        ),
        IdghamMimNunItem(
          id: 'im_r1_siratan_mustaqiman',
          arabic: 'صِرَاطًا مُّسْتَقِيمًا',
          hindiReading: 'सिरात़म मुस्तक़ीमन',
          englishReading: 'Siratam-mustaqiman',
          targetLetter: IdghamMimNunLetter.mim,
          sourceType: IdghamMimNunSourceType.tanween,
          noteHindi: 'صِرَاطًا के दो ज़बर (तनवीन) के बाद مُّسْتَقِيمًا का मीम (مُّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Siratan is followed by Mim (مُّ); merge with ghunnah.',
        ),

        // Row 2 (RTL: right to left)
        IdghamMimNunItem(
          id: 'im_r2_an_man',
          arabic: 'عَنْ مَّنْ',
          hindiReading: 'अम मन',
          englishReading: '\'Am-man',
          targetLetter: IdghamMimNunLetter.mim,
          sourceType: IdghamMimNunSourceType.noonSakin,
          noteHindi: 'عَنْ के नून साकिन के बाद مَّنْ का मीम (مَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in \'An is followed by Mim (مَّ); merge with ghunnah.',
        ),
        IdghamMimNunItem(
          id: 'im_r2_khayrun_min',
          arabic: 'خَيْرٌ مِّنْ',
          hindiReading: 'ख़ैरम् मिन',
          englishReading: 'Khayrum-min',
          targetLetter: IdghamMimNunLetter.mim,
          sourceType: IdghamMimNunSourceType.tanween,
          noteHindi: 'خَيْرٌ के दो पेश (तनवीन) के बाद مِّنْ का मीम (مِّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Khayrun is followed by Mim (مِّ); merge with ghunnah.',
        ),
        IdghamMimNunItem(
          id: 'im_r2_min_mithlihi',
          arabic: 'مِنْ مِّثْلِهِ',
          hindiReading: 'मिम् मिसलिह़ि',
          englishReading: 'Mim-mithlihi',
          targetLetter: IdghamMimNunLetter.mim,
          sourceType: IdghamMimNunSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद مِّثْلِهِ का मीम (مِّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Min is followed by Mim (مِّ); merge with ghunnah.',
        ),
      ],
    ),

    IdghamMimNunSection(
      id: 'idgham_nun',
      titleHindi: 'इदगाम नून',
      titleEnglish: 'Idgham Nun (Assimilation into Nun with Ghunnah)',
      ruleNoteHindi:
          'जब नून साकिन (نْ) या तनवीन के बाद नून (ن) आए तो गुन्ना के साथ नून में मिलाकर पढ़ा जाता है (इदगामे कामिल)।',
      ruleNoteEnglish:
          'When Noon Sakin or Tanween is followed by Nun (ن), assimilate into Nun with nasal ghunnah (Idgham Kamil).',
      targetLetter: IdghamMimNunLetter.nun,
      items: <IdghamMimNunItem>[
        // Row 1 (RTL: right to left)
        IdghamMimNunItem(
          id: 'in_r1_min_nabiyyin',
          arabic: 'مِنْ نَّبِيٍّ',
          hindiReading: 'मिन्नबिय्यिन',
          englishReading: 'Min-nabiyyin',
          targetLetter: IdghamMimNunLetter.nun,
          sourceType: IdghamMimNunSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद نَّبِيٍّ का नून (نَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Min is followed by Nun (نَّ); merge with ghunnah.',
        ),
        IdghamMimNunItem(
          id: 'in_r1_nuran_nahdi',
          arabic: 'نُورًا نَّهْدِي',
          hindiReading: 'नूरन्नहदी',
          englishReading: 'Nuran-nahdi',
          targetLetter: IdghamMimNunLetter.nun,
          sourceType: IdghamMimNunSourceType.tanween,
          noteHindi: 'نُورًا के दो ज़बर (तनवीन) के बाद نَّهْدِي का नून (نَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Tanween on Nuran is followed by Nun (نَّ); merge with ghunnah.',
        ),
        IdghamMimNunItem(
          id: 'in_r1_min_ni_matin',
          arabic: 'مِنْ نِّعْمَةٍ',
          hindiReading: 'मिन्निअमतिन',
          englishReading: 'Min-ni\'matin',
          targetLetter: IdghamMimNunLetter.nun,
          sourceType: IdghamMimNunSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद نِّعْمَةٍ का नून (نِّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Min is followed by Nun (نِّ); merge with ghunnah.',
        ),

        // Row 2 (RTL: right to left)
        IdghamMimNunItem(
          id: 'in_r2_liman_nuridu',
          arabic: 'لِمَنْ نُّرِيدُ',
          hindiReading: 'लिमन्नुरीदु',
          englishReading: 'Liman-nuridu',
          targetLetter: IdghamMimNunLetter.nun,
          sourceType: IdghamMimNunSourceType.noonSakin,
          noteHindi: 'مَنْ के नून साकिन के बाद نُّرِيدُ का नून (نُّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Man is followed by Nun (نُّ); merge with ghunnah.',
        ),
        IdghamMimNunItem(
          id: 'in_r2_faman_nakatha',
          arabic: 'فَمَنْ نَّكَثَ',
          hindiReading: 'फ़मन्नकसा',
          englishReading: 'Faman-nakatha',
          targetLetter: IdghamMimNunLetter.nun,
          sourceType: IdghamMimNunSourceType.noonSakin,
          noteHindi: 'مَنْ के नून साकिन के बाद نَّكَثَ का नून (نَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Man is followed by Nun (نَّ); merge with ghunnah.',
        ),
        IdghamMimNunItem(
          id: 'in_r2_min_nasirina',
          arabic: 'مِنْ نَّصِيرِينَ',
          hindiReading: 'मिन्नसीरीना',
          englishReading: 'Min-nasirina',
          targetLetter: IdghamMimNunLetter.nun,
          sourceType: IdghamMimNunSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद نَّصِيرِينَ का नून (نَّ) आया है; गुन्ना के साथ मिलाकर पढ़ेंगे।',
          noteEnglish: 'Noon Sakin in Min is followed by Nun (نَّ); merge with ghunnah.',
        ),
      ],
    ),
  ];
}
