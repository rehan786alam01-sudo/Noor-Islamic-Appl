class KhadaZabarItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;

  const KhadaZabarItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
  });
}

class KhadaZabarData {
  static const List<KhadaZabarItem> items = <KhadaZabarItem>[
    KhadaZabarItem(id: 'alif_khada_zabar', arabic: 'اٰ', hindiReading: 'अलिफ़ खड़ा ज़बर आ', englishReading: 'Alif Khada Zabar'),
    KhadaZabarItem(id: 'ba_khada_zabar', arabic: 'بٰ', hindiReading: 'बा खड़ा ज़बर बा', englishReading: 'Ba Khada Zabar'),
    KhadaZabarItem(id: 'ta_khada_zabar', arabic: 'تٰ', hindiReading: 'ता खड़ा ज़बर ता', englishReading: 'Ta Khada Zabar'),
    KhadaZabarItem(id: 'tha_khada_zabar', arabic: 'ثٰ', hindiReading: 'सा खड़ा ज़बर सा', englishReading: 'Tha Khada Zabar'),
    KhadaZabarItem(id: 'jeem_khada_zabar', arabic: 'جٰ', hindiReading: 'जीम खड़ा ज़बर जा', englishReading: 'Jim Khada Zabar'),
    KhadaZabarItem(id: 'ha_soft_khada_zabar', arabic: 'حٰ', hindiReading: 'हा खड़ा ज़बर हा', englishReading: 'Ha Khada Zabar'),
    KhadaZabarItem(id: 'kha_khada_zabar', arabic: 'خٰ', hindiReading: 'ख़ा खड़ा ज़बर ख़ा', englishReading: 'Kha Khada Zabar'),
    KhadaZabarItem(id: 'dal_khada_zabar', arabic: 'دٰ', hindiReading: 'दाल खड़ा ज़बर दा', englishReading: 'Dal Khada Zabar'),
    KhadaZabarItem(id: 'dhal_khada_zabar', arabic: 'ذٰ', hindiReading: 'ज़ाल खड़ा ज़बर ज़ा', englishReading: 'Dhal Khada Zabar'),
    KhadaZabarItem(id: 'ra_khada_zabar', arabic: 'رٰ', hindiReading: 'रॉ खड़ा ज़बर रा', englishReading: 'Ra Khada Zabar'),
    KhadaZabarItem(id: 'zay_khada_zabar', arabic: 'زٰ', hindiReading: 'ज़ा खड़ा ज़बर ज़ा', englishReading: 'Zay Khada Zabar'),
    KhadaZabarItem(id: 'seen_khada_zabar', arabic: 'سٰ', hindiReading: 'सीन खड़ा ज़बर सा', englishReading: 'Seen Khada Zabar'),
    KhadaZabarItem(id: 'sheen_khada_zabar', arabic: 'شٰ', hindiReading: 'शीन खड़ा ज़बर शा', englishReading: 'Sheen Khada Zabar'),
    KhadaZabarItem(id: 'sad_khada_zabar', arabic: 'صٰ', hindiReading: 'साद खड़ा ज़बर सा', englishReading: 'Sad Khada Zabar'),
    KhadaZabarItem(id: 'dad_khada_zabar', arabic: 'ضٰ', hindiReading: 'द्वाद खड़ा ज़बर दा', englishReading: 'Dad Khada Zabar'),
    KhadaZabarItem(id: 'taa_khada_zabar', arabic: 'طٰ', hindiReading: 'तो खड़ा ज़बर ता', englishReading: 'Ta Khada Zabar'),
    KhadaZabarItem(id: 'zaa_khada_zabar', arabic: 'ظٰ', hindiReading: 'ज़ो खड़ा ज़बर ज़ा', englishReading: 'Za Khada Zabar'),
    KhadaZabarItem(id: 'ain_khada_zabar', arabic: 'عٰ', hindiReading: 'ऐन खड़ा ज़बर आ', englishReading: 'Ain Khada Zabar'),
    KhadaZabarItem(id: 'ghain_khada_zabar', arabic: 'غٰ', hindiReading: 'ग़ैन खड़ा ज़बर ग़ा', englishReading: 'Ghain Khada Zabar'),
    KhadaZabarItem(id: 'fa_khada_zabar', arabic: 'فٰ', hindiReading: 'फ़ा खड़ा ज़बर फ़ा', englishReading: 'Fa Khada Zabar'),
    KhadaZabarItem(id: 'qaf_khada_zabar', arabic: 'قٰ', hindiReading: 'क़ाफ़ खड़ा ज़बर क़ा', englishReading: 'Qaf Khada Zabar'),
    KhadaZabarItem(id: 'kaf_khada_zabar', arabic: 'كٰ', hindiReading: 'काफ़ खड़ा ज़बर का', englishReading: 'Kaf Khada Zabar'),
    KhadaZabarItem(id: 'lam_khada_zabar', arabic: 'لٰ', hindiReading: 'लाम खड़ा ज़बर ला', englishReading: 'Lam Khada Zabar'),
    KhadaZabarItem(id: 'meem_khada_zabar', arabic: 'مٰ', hindiReading: 'मीम खड़ा ज़बर मा', englishReading: 'Meem Khada Zabar'),
    KhadaZabarItem(id: 'noon_khada_zabar', arabic: 'نٰ', hindiReading: 'नून खड़ा ज़बर ना', englishReading: 'Noon Khada Zabar'),
    KhadaZabarItem(id: 'waw_khada_zabar', arabic: 'وٰ', hindiReading: 'वाव खड़ा ज़बर वा', englishReading: 'Waw Khada Zabar'),
    KhadaZabarItem(id: 'ha_round_khada_zabar', arabic: 'هٰ', hindiReading: 'हा खड़ा ज़बर हा', englishReading: 'Ha Khada Zabar'),
    KhadaZabarItem(id: 'hamza_khada_zabar', arabic: 'ءٰ', hindiReading: 'हमज़ा खड़ा ज़बर आ', englishReading: 'Hamza Khada Zabar'),
    KhadaZabarItem(id: 'ya_khada_zabar', arabic: 'يٰ', hindiReading: 'या खड़ा ज़बर या', englishReading: 'Ya Khada Zabar'),
    KhadaZabarItem(id: 'bari_ya_khada_zabar', arabic: 'ےٰ', hindiReading: 'बड़ी या खड़ा ज़बर या', englishReading: 'Bari Ya Khada Zabar'),
  ];
}
