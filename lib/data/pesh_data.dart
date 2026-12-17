class PeshItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;

  const PeshItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
  });
}

class PeshData {
  static const List<PeshItem> items = <PeshItem>[
    PeshItem(id: 'alif_pesh', arabic: 'اُ', hindiReading: 'अलिफ़ पेश उ', englishReading: 'Alif Pesh'),
    PeshItem(id: 'ba_pesh', arabic: 'بُ', hindiReading: 'बा पेश बु', englishReading: 'Ba Pesh'),
    PeshItem(id: 'ta_pesh', arabic: 'تُ', hindiReading: 'ता पेश तु', englishReading: 'Ta Pesh'),
    PeshItem(id: 'tha_pesh', arabic: 'ثُ', hindiReading: 'सा पेश सु', englishReading: 'Tha Pesh'),
    PeshItem(id: 'jeem_pesh', arabic: 'جُ', hindiReading: 'जीम पेश जु', englishReading: 'Jim Pesh'),
    PeshItem(id: 'ha_soft_pesh', arabic: 'حُ', hindiReading: 'हा पेश हु', englishReading: 'Ha Pesh'),
    PeshItem(id: 'kha_pesh', arabic: 'خُ', hindiReading: 'ख़ा पेश ख़ु', englishReading: 'Kha Pesh'),
    PeshItem(id: 'dal_pesh', arabic: 'دُ', hindiReading: 'दाल पेश दु', englishReading: 'Dal Pesh'),
    PeshItem(id: 'dhal_pesh', arabic: 'ذُ', hindiReading: 'ज़ाल पेश ज़ु', englishReading: 'Dhal Pesh'),
    PeshItem(id: 'ra_pesh', arabic: 'رُ', hindiReading: 'रॉ पेश रु', englishReading: 'Ra Pesh'),
    PeshItem(id: 'zay_pesh', arabic: 'زُ', hindiReading: 'ज़ा पेश ज़ु', englishReading: 'Zay Pesh'),
    PeshItem(id: 'seen_pesh', arabic: 'سُ', hindiReading: 'सीन पेश सु', englishReading: 'Seen Pesh'),
    PeshItem(id: 'sheen_pesh', arabic: 'شُ', hindiReading: 'शीन पेश शु', englishReading: 'Sheen Pesh'),
    PeshItem(id: 'sad_pesh', arabic: 'صُ', hindiReading: 'साद पेश सु', englishReading: 'Sad Pesh'),
    PeshItem(id: 'dad_pesh', arabic: 'ضُ', hindiReading: 'द्वाद पेश दु', englishReading: 'Dad Pesh'),
    PeshItem(id: 'taa_pesh', arabic: 'طُ', hindiReading: 'तो पेश तु', englishReading: 'Ta Pesh'),
    PeshItem(id: 'zaa_pesh', arabic: 'ظُ', hindiReading: 'ज़ो पेश ज़ु', englishReading: 'Za Pesh'),
    PeshItem(id: 'ain_pesh', arabic: 'عُ', hindiReading: 'ऐन पेश उ', englishReading: 'Ain Pesh'),
    PeshItem(id: 'ghain_pesh', arabic: 'غُ', hindiReading: 'ग़ैन पेश ग़ु', englishReading: 'Ghain Pesh'),
    PeshItem(id: 'fa_pesh', arabic: 'فُ', hindiReading: 'फ़ा पेश फ़ु', englishReading: 'Fa Pesh'),
    PeshItem(id: 'qaf_pesh', arabic: 'قُ', hindiReading: 'क़ाफ़ पेश क़ु', englishReading: 'Qaf Pesh'),
    PeshItem(id: 'kaf_pesh', arabic: 'كُ', hindiReading: 'काफ़ पेश कु', englishReading: 'Kaf Pesh'),
    PeshItem(id: 'lam_pesh', arabic: 'لُ', hindiReading: 'लाम पेश लु', englishReading: 'Lam Pesh'),
    PeshItem(id: 'meem_pesh', arabic: 'مُ', hindiReading: 'मीम पेश मु', englishReading: 'Meem Pesh'),
    PeshItem(id: 'noon_pesh', arabic: 'نُ', hindiReading: 'नून पेश नु', englishReading: 'Noon Pesh'),
    PeshItem(id: 'waw_pesh', arabic: 'وُ', hindiReading: 'वाव पेश वु', englishReading: 'Waw Pesh'),
    PeshItem(id: 'ha_round_pesh', arabic: 'هُ', hindiReading: 'हा पेश हु', englishReading: 'Ha Pesh'),
    PeshItem(id: 'hamza_pesh', arabic: 'ءُ', hindiReading: 'हमज़ा पेश उ', englishReading: 'Hamza Pesh'),
    PeshItem(id: 'ya_pesh', arabic: 'يُ', hindiReading: 'या पेश यु', englishReading: 'Ya Pesh'),
    PeshItem(id: 'bari_ya_pesh', arabic: 'ےُ', hindiReading: 'बड़ी या पेश यु', englishReading: 'Bari Ya Pesh'),
  ];
}
