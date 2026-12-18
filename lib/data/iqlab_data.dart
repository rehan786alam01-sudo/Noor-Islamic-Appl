enum IqlabSourceType {
  noonSakin,
  tanween,
}

class IqlabExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final IqlabSourceType sourceType;
  final String noteHindi;
  final String noteEnglish;

  const IqlabExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.sourceType,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class IqlabBlockSection {
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final List<IqlabExampleItem> items;

  const IqlabBlockSection({
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.items,
  });
}

class IqlabData {
  static const String lessonTitleHindi = 'एक़लाब';
  static const String lessonTitleEnglish =
      'Iqlab (Conversion to Mim with Ghunnah)';
  static const String pageNumberLabel = '106';

  static const String ruleSummaryHindi =
      'जब नून साकिन (نْ) या तनवीन (ً ، ٍ ، ٌ) के बाद बा (ب) आए तो नून/तनवीन की आवाज़ को मीम (م) की आवाज़ में बदलकर गुन्ना के साथ पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When Noon Sakin (نْ) or Tanween is followed by Ba (ب), it is converted into a Mim sound with nasal ghunnah.';

  // स्क्रीनशॉट (1797532261698.jpeg / पेज 106) के अनुसार दोनों ब्लॉकों के उदाहरण
  static const List<IqlabBlockSection> blocks = <IqlabBlockSection>[
    IqlabBlockSection(
      id: 'block_1',
      titleHindi: 'एक़लाब मिसालें — भाग 1',
      titleEnglish: 'Iqlab Examples — Part 1',
      items: <IqlabExampleItem>[
        // Row 1 (RTL: right to left)
        IqlabExampleItem(
          id: 'b1_r1_man_bakhila',
          arabic: 'مَنْۢ بَخِلَ',
          hindiReading: 'मम बख़िला',
          englishReading: 'Mam Bakhila',
          sourceType: IqlabSourceType.noonSakin,
          noteHindi:
              'مَنْ के नून साकिन के बाद بَخِلَ का बा (بَ) आया है, यहाँ एक़लाब होगा।',
          noteEnglish:
              'Noon Sakin in Man is followed by Ba (بَ); apply Iqlab with ghunnah.',
        ),
        IqlabExampleItem(
          id: 'b1_r1_lanasfalan_bin_nasiyah',
          arabic: 'لَنَسْفَعًاۢ بِالنَّاصِيَةِ ॰',
          hindiReading: 'लनस्फ़अम बिन नासियह',
          englishReading: 'Lanasfa\'am Bin-Nasiyah',
          sourceType: IqlabSourceType.tanween,
          noteHindi:
              'لَنَسْفَعًا के दो ज़बर (तनवीन) के बाद بِالنَّاصِيَةِ का बा (بِ) आया है।',
          noteEnglish:
              'Tanween on Lanasfa\'an is followed by Ba (بِ); apply Iqlab.',
        ),

        // Row 2 (RTL: right to left)
        IqlabExampleItem(
          id: 'b1_r2_min_baynis_sulbi',
          arabic: 'مِنْۢ بَيْنِ الصُّلْبِ',
          hindiReading: 'मिम् बैनिस सुल्बि',
          englishReading: 'Mim Baynis-Sulbi',
          sourceType: IqlabSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद بَيْنِ का बा (بَ) आया है।',
          noteEnglish: 'Noon Sakin in Min is followed by Ba (بَ); apply Iqlab.',
        ),
        IqlabExampleItem(
          id: 'b1_r2_kiramin_bararatin',
          arabic: 'كِرَامٍۢ بَرَرَةٍ ॰',
          hindiReading: 'किरामिम् बररतिन',
          englishReading: 'Kiramin Bararatin',
          sourceType: IqlabSourceType.tanween,
          noteHindi:
              'كِرَامٍ के दो ज़ेर (तनवीन) के बाद بَرَرَةٍ का बा (بَ) आया है।',
          noteEnglish: 'Tanween on Kiramin is followed by Ba (بَ); apply Iqlab.',
        ),

        // Row 3 (RTL: right to left)
        IqlabExampleItem(
          id: 'b1_r3_min_ba_di',
          arabic: 'مِنْۢ بَعْدِ',
          hindiReading: 'मिम् बअदि',
          englishReading: 'Mim Ba\'di',
          sourceType: IqlabSourceType.noonSakin,
          noteHindi: 'مِنْ के नून साकिन के बाद بَعْدِ का बा (بَ) आया है।',
          noteEnglish: 'Noon Sakin in Min is followed by Ba (بَ); apply Iqlab.',
        ),
        IqlabExampleItem(
          id: 'b1_r3_mutahharatin_bi_aydi_safaratin',
          arabic: 'مُطَهَّرَةٍۢ بِاَيْدِي سَفَرَةٍ',
          hindiReading: 'मुतह़्ह़रतिम् बिअयदी सफ़रतिन',
          englishReading: 'Mutahharatim Bi\'aydi Safaratin',
          sourceType: IqlabSourceType.tanween,
          noteHindi:
              'مُطَهَّرَةٍ के दो ज़ेर (तनवीन) के बाद بِاَيْدِي का बा (بِ) आया है।',
          noteEnglish:
              'Tanween on Mutahharatin is followed by Ba (بِ); apply Iqlab.',
        ),

        // Row 4 (RTL: right to left)
        IqlabExampleItem(
          id: 'b1_r4_bidhanbihim',
          arabic: 'بِذَنْبِهِمْ',
          hindiReading: 'बिज़नबिह़िम',
          englishReading: 'Bidhanbihim',
          sourceType: IqlabSourceType.noonSakin,
          noteHindi: 'सुकून और गुन्ना के नियमों का स्पष्ट उच्चारण करें।',
          noteEnglish: 'Practice clear pronunciation of sukoon and nasal rules.',
        ),
        IqlabExampleItem(
          id: 'b1_r4_khabirun_bima_tamaluna',
          arabic: 'خَبِيرٌۢ بِمَا تَعْمَلُونَ ॰',
          hindiReading: 'ख़बीरम् बिमा तअमलून',
          englishReading: 'Khabirum Bima Ta\'maluna',
          sourceType: IqlabSourceType.tanween,
          noteHindi:
              'خَبِيرٌ के दो पेश (तनवीन) के बाद بِمَا का बा (بِ) आया है।',
          noteEnglish: 'Tanween on Khabirun is followed by Ba (بِ); apply Iqlab.',
        ),
      ],
    ),

    IqlabBlockSection(
      id: 'block_2',
      titleHindi: 'एक़लाब मिसालें — भाग 2',
      titleEnglish: 'Iqlab Examples — Part 2',
      items: <IqlabExampleItem>[
        // Row 1 (RTL: right to left)
        IqlabExampleItem(
          id: 'b2_r1_sami_un_basirun',
          arabic: 'سَمِيعٌۢ بَصِيرٌ',
          hindiReading: 'समीउम् बसीरुन्',
          englishReading: 'Sami\'um Basirun',
          sourceType: IqlabSourceType.tanween,
          noteHindi:
              'سَمِيعٌ के दो पेश (तनवीन) के बाद بَصِيرٌ का बा (بَ) आया है।',
          noteEnglish: 'Tanween on Sami\'un is followed by Ba (بَ); apply Iqlab.',
        ),
        IqlabExampleItem(
          id: 'b2_r1_kalla_layunbadhanna',
          arabic: 'كَلَّا لَيُنۢبَذَنَّ',
          hindiReading: 'कल्ला लयुम्बज़न्ना',
          englishReading: 'Kalla Layumbadhanna',
          sourceType: IqlabSourceType.noonSakin,
          noteHindi:
              'لَيُنْبَذَنَّ के नून साकिन के बाद बा (بَ) आया है, यहाँ एक़लाब होगा।',
          noteEnglish:
              'Noon Sakin before Ba (بَ) in Layumbadhanna; apply Iqlab with ghunnah.',
        ),

        // Row 2 (RTL: right to left)
        IqlabExampleItem(
          id: 'b2_r2_alimun_bidhatis_suduri',
          arabic: 'عَلِيمٌۢ بِذَاتِ الصُّدُورِ',
          hindiReading: 'अलीमुम् बिज़ातिस सुदूरी',
          englishReading: '\'Alimum Bidhatis-Suduri',
          sourceType: IqlabSourceType.tanween,
          noteHindi:
              'عَلِيمٌ के दो पेश (तनवीन) के बाद بِذَاتِ का बा (بِ) आया है।',
          noteEnglish: 'Tanween on \'Alimun is followed by Ba (بِ); apply Iqlab.',
        ),
        IqlabExampleItem(
          id: 'b2_r2_raj_un',
          arabic: 'رَجْعٌۢ',
          hindiReading: 'रजउन्',
          englishReading: 'Raj\'un',
          sourceType: IqlabSourceType.tanween,
          noteHindi: 'रुकने या मिलाने के नियम के अनुसार अभ्यास करें।',
          noteEnglish: 'Practice according to stopping or joining rules.',
        ),

        // Row 3 (RTL: right to left)
        IqlabExampleItem(
          id: 'b2_r3_ba_idun',
          arabic: 'بَعِيدٌ',
          hindiReading: 'बईदुन्',
          englishReading: 'Ba\'idun',
          sourceType: IqlabSourceType.tanween,
          noteHindi: 'तनवीन के सही उच्चारण का अभ्यास करें।',
          noteEnglish: 'Practice accurate pronunciation of Tanween.',
        ),
        IqlabExampleItem(
          id: 'b2_r3_rasulun_bima_la_tahwa',
          arabic: 'رَسُولٌۢ بِمَا لَا تَهْوٰى',
          hindiReading: 'रसूलुम् बिमा ला तह़वा',
          englishReading: 'Rasulum Bima La Tahwa',
          sourceType: IqlabSourceType.tanween,
          noteHindi:
              'رَسُولٌ के दो पेश (तनवीन) के बाद بِمَا का बा (بِ) आया है।',
          noteEnglish: 'Tanween on Rasulun is followed by Ba (بِ); apply Iqlab.',
        ),
      ],
    ),
  ];
}
