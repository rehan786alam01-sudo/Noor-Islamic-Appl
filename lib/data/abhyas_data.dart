class AbhyasItem {
  final String id;
  final String arabic;
  final String hindiName;
  final String englishName;

  const AbhyasItem({
    required this.id,
    required this.arabic,
    required this.hindiName,
    required this.englishName,
  });
}

class AbhyasData {
  static const List<AbhyasItem> items = <AbhyasItem>[
    // Row 1 (RTL: right to left)
    AbhyasItem(id: 'sad', arabic: 'ص', hindiName: 'साद', englishName: 'Sad'),
    AbhyasItem(id: 'meem', arabic: 'م', hindiName: 'मीम', englishName: 'Meem'),
    AbhyasItem(id: 'ha_soft', arabic: 'ح', hindiName: 'हा', englishName: 'Ha'),
    AbhyasItem(id: 'bari_ya', arabic: 'ے', hindiName: 'बड़ी या', englishName: 'Bari Ya'),
    AbhyasItem(id: 'seen', arabic: 'س', hindiName: 'सीन', englishName: 'Seen'),

    // Row 2 (RTL: right to left)
    AbhyasItem(id: 'ghain', arabic: 'غ', hindiName: 'ग़ैन', englishName: 'Ghain'),
    AbhyasItem(id: 'ha_round', arabic: 'ه', hindiName: 'हा', englishName: 'Ha'),
    AbhyasItem(id: 'ta', arabic: 'ت', hindiName: 'ता', englishName: 'Ta'),
    AbhyasItem(id: 'alif', arabic: 'ا', hindiName: 'अलिफ़', englishName: 'Alif'),
    AbhyasItem(id: 'zaa', arabic: 'ظ', hindiName: 'ज़ो', englishName: 'Za'),

    // Row 3 (RTL: right to left)
    AbhyasItem(id: 'dhal', arabic: 'ذ', hindiName: 'ज़ाल', englishName: 'Dhal'),
    AbhyasItem(id: 'jeem', arabic: 'ج', hindiName: 'जीम', englishName: 'Jim'),
    AbhyasItem(id: 'ba', arabic: 'ب', hindiName: 'बा', englishName: 'Ba'),
    AbhyasItem(id: 'kaf', arabic: 'ك', hindiName: 'काफ़', englishName: 'Kaf'),
    AbhyasItem(id: 'qaf', arabic: 'ق', hindiName: 'क़ाफ़', englishName: 'Qaf'),

    // Row 4 (RTL: right to left)
    AbhyasItem(id: 'taa', arabic: 'ط', hindiName: 'तो', englishName: 'Ta (Heavy)'),
    AbhyasItem(id: 'sheen', arabic: 'ش', hindiName: 'शीन', englishName: 'Sheen'),
    AbhyasItem(id: 'fa', arabic: 'ف', hindiName: 'फ़ा', englishName: 'Fa'),
    AbhyasItem(id: 'tha', arabic: 'ث', hindiName: 'सा', englishName: 'Tha'),
    AbhyasItem(id: 'ra', arabic: 'ر', hindiName: 'रॉ', englishName: 'Ra'),

    // Row 5 (RTL: right to left)
    AbhyasItem(id: 'dal', arabic: 'د', hindiName: 'दाल', englishName: 'Dal'),
    AbhyasItem(id: 'hamza', arabic: 'ء', hindiName: 'हमज़ा', englishName: 'Hamza'),
    AbhyasItem(id: 'lam', arabic: 'ل', hindiName: 'लाम', englishName: 'Lam'),
    AbhyasItem(id: 'noon', arabic: 'ن', hindiName: 'नून', englishName: 'Noon'),
    AbhyasItem(id: 'waw', arabic: 'و', hindiName: 'वाव', englishName: 'Waw'),

    // Row 6 (RTL: right to left)
    AbhyasItem(id: 'dad', arabic: 'ض', hindiName: 'द्वाद', englishName: 'Dad'),
    AbhyasItem(id: 'kha', arabic: 'خ', hindiName: 'ख़ा', englishName: 'Kha'),
    AbhyasItem(id: 'ain', arabic: 'ع', hindiName: 'ऐन', englishName: 'Ain'),
    AbhyasItem(id: 'zay', arabic: 'ز', hindiName: 'ज़ा', englishName: 'Zay'),
    AbhyasItem(id: 'ya', arabic: 'ي', hindiName: 'या', englishName: 'Ya'),
  ];
}
