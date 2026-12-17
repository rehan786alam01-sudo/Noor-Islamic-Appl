class DoZabarItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;

  const DoZabarItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
  });
}

class DoZabarData {
  static const List<DoZabarItem> items = <DoZabarItem>[
    DoZabarItem(id: 'alif_do_zabar', arabic: 'اًا', hindiReading: 'अलिफ़ दो ज़बर अन', englishReading: 'Alif Do Zabar'),
    DoZabarItem(id: 'ba_do_zabar', arabic: 'بً', hindiReading: 'बा दो ज़बर बन', englishReading: 'Ba Do Zabar'),
    DoZabarItem(id: 'ta_do_zabar', arabic: 'تً', hindiReading: 'ता दो ज़बर तन', englishReading: 'Ta Do Zabar'),
    DoZabarItem(id: 'tha_do_zabar', arabic: 'ثً', hindiReading: 'सा दो ज़बर सन', englishReading: 'Tha Do Zabar'),
    DoZabarItem(id: 'jeem_do_zabar', arabic: 'جً', hindiReading: 'जीम दो ज़बर जन', englishReading: 'Jim Do Zabar'),
    DoZabarItem(id: 'ha_soft_do_zabar', arabic: 'حً', hindiReading: 'हा दो ज़बर हन', englishReading: 'Ha Do Zabar'),
    DoZabarItem(id: 'kha_do_zabar', arabic: 'خً', hindiReading: 'ख़ा दो ज़बर ख़न', englishReading: 'Kha Do Zabar'),
    DoZabarItem(id: 'dal_do_zabar', arabic: 'دً', hindiReading: 'दाल दो ज़बर दन', englishReading: 'Dal Do Zabar'),
    DoZabarItem(id: 'dhal_do_zabar', arabic: 'ذً', hindiReading: 'ज़ाल दो ज़बर ज़न', englishReading: 'Dhal Do Zabar'),
    DoZabarItem(id: 'ra_do_zabar', arabic: 'رً', hindiReading: 'रॉ दो ज़बर रन', englishReading: 'Ra Do Zabar'),
    DoZabarItem(id: 'zay_do_zabar', arabic: 'زً', hindiReading: 'ज़ा दो ज़बर ज़न', englishReading: 'Zay Do Zabar'),
    DoZabarItem(id: 'seen_do_zabar', arabic: 'سً', hindiReading: 'सीन दो ज़बर सन', englishReading: 'Seen Do Zabar'),
    DoZabarItem(id: 'sheen_do_zabar', arabic: 'شً', hindiReading: 'शीन दो ज़बर शन', englishReading: 'Sheen Do Zabar'),
    DoZabarItem(id: 'sad_do_zabar', arabic: 'صً', hindiReading: 'साद दो ज़बर सन', englishReading: 'Sad Do Zabar'),
    DoZabarItem(id: 'dad_do_zabar', arabic: 'ضً', hindiReading: 'द्वाद दो ज़बर दन', englishReading: 'Dad Do Zabar'),
    DoZabarItem(id: 'taa_do_zabar', arabic: 'طً', hindiReading: 'तो दो ज़बर तन', englishReading: 'Ta Do Zabar'),
    DoZabarItem(id: 'zaa_do_zabar', arabic: 'ظً', hindiReading: 'ज़ो दो ज़बर ज़न', englishReading: 'Za Do Zabar'),
    DoZabarItem(id: 'ain_do_zabar', arabic: 'عً', hindiReading: 'ऐन दो ज़बर अन', englishReading: 'Ain Do Zabar'),
    DoZabarItem(id: 'ghain_do_zabar', arabic: 'غً', hindiReading: 'ग़ैन दो ज़बर ग़न', englishReading: 'Ghain Do Zabar'),
    DoZabarItem(id: 'fa_do_zabar', arabic: 'فً', hindiReading: 'फ़ा दो ज़बर फ़न', englishReading: 'Fa Do Zabar'),
    DoZabarItem(id: 'qaf_do_zabar', arabic: 'قً', hindiReading: 'क़ाफ़ दो ज़बर क़न', englishReading: 'Qaf Do Zabar'),
    DoZabarItem(id: 'kaf_do_zabar', arabic: 'كً', hindiReading: 'काफ़ दो ज़बर कन', englishReading: 'Kaf Do Zabar'),
    DoZabarItem(id: 'lam_do_zabar', arabic: 'لً', hindiReading: 'लाम दो ज़बर लन', englishReading: 'Lam Do Zabar'),
    DoZabarItem(id: 'meem_do_zabar', arabic: 'مً', hindiReading: 'मीम दो ज़बर मन', englishReading: 'Meem Do Zabar'),
    DoZabarItem(id: 'noon_do_zabar', arabic: 'نً', hindiReading: 'नून दो ज़बर नन', englishReading: 'Noon Do Zabar'),
    DoZabarItem(id: 'waw_do_zabar', arabic: 'وً', hindiReading: 'वाव दो ज़बर वन', englishReading: 'Waw Do Zabar'),
    DoZabarItem(id: 'ha_round_do_zabar', arabic: 'هً', hindiReading: 'हा दो ज़बर हन', englishReading: 'Ha Do Zabar'),
    DoZabarItem(id: 'hamza_do_zabar', arabic: 'ءً', hindiReading: 'हमज़ा दो ज़बर अन', englishReading: 'Hamza Do Zabar'),
    DoZabarItem(id: 'ya_do_zabar', arabic: 'يً', hindiReading: 'या दो ज़बर यन', englishReading: 'Ya Do Zabar'),
    DoZabarItem(id: 'bari_ya_do_zabar', arabic: 'ےً', hindiReading: 'बड़ी या दो ज़बर यन', englishReading: 'Bari Ya Do Zabar'),
  ];
}
