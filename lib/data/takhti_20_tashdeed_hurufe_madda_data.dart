class Takhti20TashdeedMaddaItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String noteHindi;
  final String noteEnglish;

  const Takhti20TashdeedMaddaItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class Takhti20TashdeedHurufeMaddaData {
  static const String takhtiTitleHindi = '20 तख़्ती नम्बर';
  static const String takhtiTitleEnglish = 'Takhti Number 20';

  static const String subTitleHindi = 'तशदीद हुरूफ़े मद्दा';
  static const String subTitleEnglish = 'Tashdeed on Hurufe Maddah';

  static const String pageNumberLabel = '98';

  static const String ruleSummaryHindi =
      'जब हुरूफ़े मद्दा के बाद तशदीद (ّ) वाला हर्फ़ आए तो मद् को खींचकर तशदीद वाले हर्फ़ पर ज़ोर देकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When a Madd letter is followed by a letter with Shadda (ّ), prolong the Madd and emphasize the Shadda letter.';

  // स्क्रीनशॉट (1000197426.jpg / पेज 98) के अनुसार ऊपर से नीचे सभी 7 उदाहरण
  static const List<Takhti20TashdeedMaddaItem> items =
      <Takhti20TashdeedMaddaItem>[
    Takhti20TashdeedMaddaItem(
      id: 't20_1_walad_dallin',
      arabic: 'غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ ॰',
      hindiReading: 'ग़ैरिल मग़द़ूबि अलैहिम वलद़ द़ाल्लीन',
      englishReading: 'Ghayril-Maghdubi \'Alayhim Walad-Dallin',
      noteHindi: 'الضَّالِّينَ में अलिफ़ मद्दा के बाद लाम (لِّ) पर तशदीद है।',
      noteEnglish: 'In الضَّالِّينَ, Alif Madd is followed by Lam with Shadda (لِّ).',
    ),
    Takhti20TashdeedMaddaItem(
      id: 't20_2_dallan_fahada',
      arabic: 'وَوَجَدَكَ ضَالًّا فَهَدٰى ॰',
      hindiReading: 'ववजदका द़ाल्लन फ़हदा',
      englishReading: 'Wa Wajadaka Dallan Fahada',
      noteHindi: 'ضَالًّا में अलिफ़ मद्दा के बाद लाम (لًّا) पर तशदीद है।',
      noteEnglish: 'In ضَالًّا, Alif Madd is followed by Lam with Shadda (لًّا).',
    ),
    Takhti20TashdeedMaddaItem(
      id: 't20_3_at_tammatul_kubra',
      arabic: 'فَاِذَا جَاءَتِ الطَّامَّةُ الْكُبْرٰى ॰',
      hindiReading: 'फ़इज़ा जाअतित ताम्मतुल् कुबरा',
      englishReading: 'Fa-Idha Ja\'atit-Tammatul-Kubra',
      noteHindi: 'الطَّامَّةُ में अलिफ़ मद्दा के बाद मीम (مَّ) पर तशदीद है।',
      noteEnglish: 'In الطَّامَّةُ, Alif Madd is followed by Mim with Shadda (مَّ).',
    ),
    Takhti20TashdeedMaddaItem(
      id: 't20_4_as_sakhkhah',
      arabic: 'فَاِذَا جَاءَتِ الصَّاخَّةُ ॰',
      hindiReading: 'फ़इज़ा जाअतिस साख्ख़ह',
      englishReading: 'Fa-Idha Ja\'atis-Sakhkhah',
      noteHindi: 'الصَّاخَّةُ में अलिफ़ मद्दा के बाद ख़ा (خَّ) पर तशदीद है।',
      noteEnglish: 'In الصَّاخَّةُ, Alif Madd is followed by Kha with Shadda (خَّ).',
    ),
    Takhti20TashdeedMaddaItem(
      id: 't20_5_tahadduna',
      arabic: 'وَلَا تَحٰضُّونَ عَلٰى طَعَامِ الْمِسْكِينِ ॰',
      hindiReading: 'वला तह़ाद्द़ूना अला तआमिल मिस्कीन',
      englishReading: 'Wa La Tahadduna \'Ala Ta\'amil-Miskin',
      noteHindi: 'تَحٰضُّونَ में अलिफ़ मद्दा के बाद द़ाद (ضُّ) पर तशदीद है।',
      noteEnglish: 'In تَحٰضُّونَ, Alif Madd is followed by Dad with Shadda (ضُّ).',
    ),
    Takhti20TashdeedMaddaItem(
      id: 't20_6_wa_idha_raawhum',
      arabic: 'وَاِذَا رَاَوْهُمْ ॰',
      hindiReading: 'वइज़ा रअउहुम',
      englishReading: 'Wa Idha Ra\'awhum',
      noteHindi: 'رَاَوْهُمْ में अलिफ़ और वाव मद्दा/सुकून का अभ्यास है।',
      noteEnglish: 'Practice of Alif and Waw joining in رَاَوْهُمْ.',
    ),
    Takhti20TashdeedMaddaItem(
      id: 't20_7_la_dallun',
      arabic: 'قَالُوا اِنَّ هٰؤُلَاءِ لَضَالُّونَ ॰',
      hindiReading: 'क़ालू इन्न ह़ाउलाइ लद़ाल्लून',
      englishReading: 'Qalu Inna Ha\'ula\'i La-Dallun',
      noteHindi: 'لَضَالُّونَ में अलिफ़ मद्दा के बाद द़ाद (ضُّ) पर तशदीद है।',
      noteEnglish: 'In لَضَالُّونَ, Alif Madd is followed by Dad with Shadda (ضُّ).',
    ),
  ];
}
