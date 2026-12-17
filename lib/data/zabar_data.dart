class ZabarItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;

  const ZabarItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
  });
}

class ZabarData {
  static const List<ZabarItem> items = <ZabarItem>[
    ZabarItem(id: 'alif_zabar', arabic: 'اَ', hindiReading: 'अलिफ़ ज़बर अ', englishReading: 'Alif Zabar'),
    ZabarItem(id: 'ba_zabar', arabic: 'بَ', hindiReading: 'बा ज़बर ब', englishReading: 'Ba Zabar'),
    ZabarItem(id: 'ta_zabar', arabic: 'تَ', hindiReading: 'ता ज़बर त', englishReading: 'Ta Zabar'),
    ZabarItem(id: 'tha_zabar', arabic: 'ثَ', hindiReading: 'सा ज़बर स', englishReading: 'Tha Zabar'),
    ZabarItem(id: 'jeem_zabar', arabic: 'جَ', hindiReading: 'जीम ज़बर ज', englishReading: 'Jim Zabar'),
    ZabarItem(id: 'ha_soft_zabar', arabic: 'حَ', hindiReading: 'हा ज़बर ह', englishReading: 'Ha Zabar'),
    ZabarItem(id: 'kha_zabar', arabic: 'خَ', hindiReading: 'ख़ा ज़बर ख़', englishReading: 'Kha Zabar'),
    ZabarItem(id: 'dal_zabar', arabic: 'دَ', hindiReading: 'दाल ज़बर द', englishReading: 'Dal Zabar'),
    ZabarItem(id: 'dhal_zabar', arabic: 'ذَ', hindiReading: 'ज़ाल ज़बर ज़', englishReading: 'Dhal Zabar'),
    ZabarItem(id: 'ra_zabar', arabic: 'رَ', hindiReading: 'रॉ ज़बर र', englishReading: 'Ra Zabar'),
    ZabarItem(id: 'zay_zabar', arabic: 'زَ', hindiReading: 'ज़ा ज़बर ज़', englishReading: 'Zay Zabar'),
    ZabarItem(id: 'seen_zabar', arabic: 'سَ', hindiReading: 'सीन ज़बर स', englishReading: 'Seen Zabar'),
    ZabarItem(id: 'sheen_zabar', arabic: 'شَ', hindiReading: 'शीन ज़बर श', englishReading: 'Sheen Zabar'),
    ZabarItem(id: 'sad_zabar', arabic: 'صَ', hindiReading: 'साद ज़बर स', englishReading: 'Sad Zabar'),
    ZabarItem(id: 'dad_zabar', arabic: 'ضَ', hindiReading: 'द्वाद ज़बर द', englishReading: 'Dad Zabar'),
    ZabarItem(id: 'taa_zabar', arabic: 'طَ', hindiReading: 'तो ज़बर त', englishReading: 'Ta Zabar'),
    ZabarItem(id: 'zaa_zabar', arabic: 'ظَ', hindiReading: 'ज़ो ज़बर ज़', englishReading: 'Za Zabar'),
    ZabarItem(id: 'ain_zabar', arabic: 'عَ', hindiReading: 'ऐन ज़बर अ', englishReading: 'Ain Zabar'),
    ZabarItem(id: 'ghain_zabar', arabic: 'غَ', hindiReading: 'ग़ैन ज़बर ग़', englishReading: 'Ghain Zabar'),
    ZabarItem(id: 'fa_zabar', arabic: 'فَ', hindiReading: 'फ़ा ज़बर फ़', englishReading: 'Fa Zabar'),
    ZabarItem(id: 'qaf_zabar', arabic: 'قَ', hindiReading: 'क़ाफ़ ज़बर क़', englishReading: 'Qaf Zabar'),
    ZabarItem(id: 'kaf_zabar', arabic: 'كَ', hindiReading: 'काफ़ ज़बर क', englishReading: 'Kaf Zabar'),
    ZabarItem(id: 'lam_zabar', arabic: 'لَ', hindiReading: 'लाम ज़बर ल', englishReading: 'Lam Zabar'),
    ZabarItem(id: 'meem_zabar', arabic: 'مَ', hindiReading: 'मीम ज़बर म', englishReading: 'Meem Zabar'),
    ZabarItem(id: 'noon_zabar', arabic: 'نَ', hindiReading: 'नून ज़बर न', englishReading: 'Noon Zabar'),
    ZabarItem(id: 'waw_zabar', arabic: 'وَ', hindiReading: 'वाव ज़बर व', englishReading: 'Waw Zabar'),
    ZabarItem(id: 'ha_round_zabar', arabic: 'هَ', hindiReading: 'हा ज़बर ह', englishReading: 'Ha Zabar'),
    ZabarItem(id: 'hamza_zabar', arabic: 'ءَ', hindiReading: 'हमज़ा ज़बर अ', englishReading: 'Hamza Zabar'),
    ZabarItem(id: 'ya_zabar', arabic: 'يَ', hindiReading: 'या ज़बर य', englishReading: 'Ya Zabar'),
    ZabarItem(id: 'bari_ya_zabar', arabic: 'ےَ', hindiReading: 'बड़ी या ज़बर य', englishReading: 'Bari Ya Zabar'),
  ];
}
