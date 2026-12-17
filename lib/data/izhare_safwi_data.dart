class IzhareSafwiItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String followingLetterArabic;
  final String noteHindi;
  final String noteEnglish;

  const IzhareSafwiItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.followingLetterArabic,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class IzhareSafwiRow {
  final String id;
  final List<IzhareSafwiItem> items;

  const IzhareSafwiRow({
    required this.id,
    required this.items,
  });
}

class IzhareSafwiData {
  static const String lessonTitleHindi = 'इज़्हारे सफ़वी';
  static const String lessonTitleEnglish = 'Izhar Shafawi (Clear Labial Pronunciation)';
  static const String pageNumberLabel = '101';

  static const String ruleSummaryHindi =
      'जब मीम साकिन (مْ) के बाद मीम (م) और बा (ب) के अलावा कोई दूसरा हर्फ़ आए तो बिना गुन्ना के मीम को साफ़ और ज़ाहिर करके पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When Mim Sakin (مْ) is followed by any letter other than Mim (م) or Ba (ب), pronounce the Mim clearly without ghunnah.';

  // स्क्रीनशॉट (1797532049554.jpeg / पेज 101) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 5 उदाहरण
  static const List<IzhareSafwiRow> rows = <IzhareSafwiRow>[
    // Row 1 (RTL: right to left)
    IzhareSafwiRow(
      id: 'row_1',
      items: <IzhareSafwiItem>[
        IzhareSafwiItem(
          id: 'r1_hum_fiha',
          arabic: 'هُمْ فِيهَا',
          hindiReading: 'ह़ुम फ़ीह़ा',
          englishReading: 'Hum Fiha',
          followingLetterArabic: 'ف',
          noteHindi: 'मीम साकिन (مْ) के बाद फ़ा (فِ) आया है, इसलिए बिना गुन्ना के साफ़ पढ़ेंगे।',
          noteEnglish: 'Mim Sakin is followed by Fa (فِ), so pronounce clearly without ghunnah.',
        ),
        IzhareSafwiItem(
          id: 'r1_lakum_dinukum',
          arabic: 'لَكُمْ دِينُكُمْ',
          hindiReading: 'लकुम दीनुकुम',
          englishReading: 'Lakum Dinukum',
          followingLetterArabic: 'د',
          noteHindi: 'लकुम् के मीम साकिन के बाद दाल (دِ) आया है, इसलिए साफ़ पढ़ेंगे।',
          noteEnglish: 'Mim Sakin in Lakum is followed by Dal (دِ), so pronounce clearly.',
        ),
        IzhareSafwiItem(
          id: 'r1_lam_yalbasu',
          arabic: 'لَمْ يَلْبَسُوا',
          hindiReading: 'लम यल्बसू',
          englishReading: 'Lam Yalbasu',
          followingLetterArabic: 'ي',
          noteHindi: 'लम् के मीम साकिन के बाद या (يَ) आया है, इसलिए साफ़ पढ़ेंगे।',
          noteEnglish: 'Mim Sakin in Lam is followed by Ya (يَ), so pronounce clearly.',
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    IzhareSafwiRow(
      id: 'row_2',
      items: <IzhareSafwiItem>[
        IzhareSafwiItem(
          id: 'r2_lahum_ajrun',
          arabic: 'لَهُمْ اَجْرٌ',
          hindiReading: 'लह़ुम अजरुन्',
          englishReading: 'Lahum Ajrun',
          followingLetterArabic: 'ء',
          noteHindi: 'लहुम् के मीम साकिन के बाद हमज़ा (اَ) आया है, इसलिए साफ़ पढ़ेंगे।',
          noteEnglish: 'Mim Sakin in Lahum is followed by Hamza (اَ), so pronounce clearly.',
        ),
        IzhareSafwiItem(
          id: 'r2_am_lam_tundhirhum',
          arabic: 'اَمْ لَمْ تُنْذِرْهُمْ',
          hindiReading: 'अम लम तुनज़िरह़ुम',
          englishReading: 'Am Lam Tundhirhum',
          followingLetterArabic: 'ل',
          noteHindi: 'अम् के मीम साकिन के बाद लाम (لَ) आया है, इसलिए साफ़ पढ़ेंगे।',
          noteEnglish: 'Mim Sakin in Am is followed by Lam (لَ), so pronounce clearly.',
        ),
      ],
    ),
  ];
}
