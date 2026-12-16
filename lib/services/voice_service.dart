import 'package:flutter/material.dart';

enum AppCategory {
  alphabets,
  numbers,
  addition,
  world,
}

class LearningItem {
  final String badge;
  final String title;
  final String visual;
  final String speakText;
  final Color cardColor;
  final String? answerBadge;

  const LearningItem({
    required this.badge,
    required this.title,
    required this.visual,
    required this.speakText,
    required this.cardColor,
    this.answerBadge,
  });
}

class LearningData {
  static const List<String> hindiPraiseLines = [
    'वाह! बहुत बढ़िया शाबाश!',
    'ज़बरदस्त! तुम तो कमाल कर रहे हो!',
    'एकदम सही! ऐसे ही सीखते रहो!',
    'शाबाशी! ताली बजाओ!',
  ];

  static const List<String> englishPraiseLines = [
    'Awesome job! Superstar!',
    'Great going! You nailed it!',
    'Super smart! Keep learning!',
    'Bravo! High five!',
  ];

  static const List<LearningItem> hindiAlphabets = [
    LearningItem(badge: 'अ', title: 'अनार', visual: '🍎', speakText: 'अ से अनार', cardColor: Color(0xFFFF6B6B)),
    LearningItem(badge: 'आ', title: 'आम', visual: '🥭', speakText: 'आ से आम', cardColor: Color(0xFFFFB703)),
    LearningItem(badge: 'इ', title: 'इमली', visual: '🌿', speakText: 'इ से इमली', cardColor: Color(0xFF2EC4B6)),
    LearningItem(badge: 'ई', title: 'ईख', visual: '🎋', speakText: 'ई से ईख', cardColor: Color(0xFF06D6A0)),
    LearningItem(badge: 'उ', title: 'उल्लू', visual: '🦉', speakText: 'उ से उल्लू', cardColor: Color(0xFF5E60CE)),
    LearningItem(badge: 'ऊ', title: 'ऊन', visual: '🧶', speakText: 'ऊ से ऊन', cardColor: Color(0xFFFF758F)),
    LearningItem(badge: 'ए', title: 'एड़ी', visual: '🦶', speakText: 'ए से एड़ी', cardColor: Color(0xFF4EA8DE)),
    LearningItem(badge: 'ऐ', title: 'ऐनक', visual: '👓', speakText: 'ऐ से ऐनक', cardColor: Color(0xFF3A86FF)),
    LearningItem(badge: 'ओ', title: 'ओखली', visual: '🥣', speakText: 'ओ से ओखली', cardColor: Color(0xFFFF9F1C)),
    LearningItem(badge: 'औ', title: 'औरत', visual: '👩', speakText: 'औ से औरत', cardColor: Color(0xFF8338EC)),
    LearningItem(badge: 'क', title: 'कबूतर', visual: '🕊️', speakText: 'क से कबूतर', cardColor: Color(0xFF00BBF9)),
    LearningItem(badge: 'ख', title: 'खरगोश', visual: '🐇', speakText: 'ख से खरगोश', cardColor: Color(0xFFF15BB5)),
    LearningItem(badge: 'ग', title: 'गमला', visual: '🪴', speakText: 'ग से गमला', cardColor: Color(0xFF00C49A)),
    LearningItem(badge: 'घ', title: 'घड़ी', visual: '⏰', speakText: 'घ से घड़ी', cardColor: Color(0xFFFB8500)),
    LearningItem(badge: 'च', title: 'चम्मच', visual: '🥄', speakText: 'च से चम्मच', cardColor: Color(0xFF48CAE4)),
    LearningItem(badge: 'छ', title: 'छतरी', visual: '☂️', speakText: 'छ से छतरी', cardColor: Color(0xFF7209B7)),
    LearningItem(badge: 'ज', title: 'जहाज', visual: '🚢', speakText: 'ज से जहाज', cardColor: Color(0xFF4361EE)),
    LearningItem(badge: 'झ', title: 'झंडा', visual: '🇮🇳', speakText: 'झ से झंडा', cardColor: Color(0xFFF77F00)),
    LearningItem(badge: 'ट', title: 'टमाटर', visual: '🍅', speakText: 'ट से टमाटर', cardColor: Color(0xFFE63946)),
    LearningItem(badge: 'ठ', title: 'ठेला', visual: '🛒', speakText: 'ठ से ठेला', cardColor: Color(0xFF0096C7)),
    LearningItem(badge: 'ड', title: 'डमरू', visual: '🥁', speakText: 'ड से डमरू', cardColor: Color(0xFFFFBE0B)),
    LearningItem(badge: 'ढ', title: 'ढोलक', visual: '🪘', speakText: 'ढ से ढोलक', cardColor: Color(0xFFFF7B00)),
    LearningItem(badge: 'त', title: 'तरबूज', visual: '🍉', speakText: 'त से तरबूज', cardColor: Color(0xFF2A9D8F)),
    LearningItem(badge: 'थ', title: 'थर्मस', visual: '🧴', speakText: 'थ से थर्मस', cardColor: Color(0xFF457B9D)),
    LearningItem(badge: 'द', title: 'दवात', visual: '✒️', speakText: 'द से दवात', cardColor: Color(0xFF6A4C93)),
    LearningItem(badge: 'ध', title: 'धनुष', visual: '🏹', speakText: 'ध से धनुष', cardColor: Color(0xFFD62828)),
    LearningItem(badge: 'न', title: 'नल', visual: '🚰', speakText: 'न से नल', cardColor: Color(0xFF00A8E8)),
    LearningItem(badge: 'प', title: 'पतंग', visual: '🪁', speakText: 'प से पतंग', cardColor: Color(0xFF3A86FF)),
    LearningItem(badge: 'फ', title: 'फल', visual: '🍇', speakText: 'फ से फल', cardColor: Color(0xFF9B5DE5)),
    LearningItem(badge: 'ब', title: 'बत्तख', visual: '🦆', speakText: 'ब से बत्तख', cardColor: Color(0xFFF4A261)),
    LearningItem(badge: 'भ', title: 'भालू', visual: '🐻', speakText: 'भ से भालू', cardColor: Color(0xFFE76F51)),
    LearningItem(badge: 'म', title: 'मछली', visual: '🐟', speakText: 'म से मछली', cardColor: Color(0xFF219EBC)),
    LearningItem(badge: 'य', title: 'यज्ञ', visual: '🔥', speakText: 'य से यज्ञ', cardColor: Color(0xFFFF595E)),
    LearningItem(badge: 'र', title: 'रथ', visual: '🛞', speakText: 'र से रथ', cardColor: Color(0xFFFB8500)),
    LearningItem(badge: 'ल', title: 'लट्टू', visual: '🪀', speakText: 'ल से लट्टू', cardColor: Color(0xFF06D6A0)),
    LearningItem(badge: 'व', title: 'वन', visual: '🌳', speakText: 'व से वन', cardColor: Color(0xFF1982C4)),
    LearningItem(badge: 'श', title: 'शेर', visual: '🦁', speakText: 'श से शेर', cardColor: Color(0xFFFF9F1C)),
    LearningItem(badge: 'स', title: 'सेब', visual: '🍏', speakText: 'स से सेब', cardColor: Color(0xFF2EC4B6)),
    LearningItem(badge: 'ह', title: 'हाथी', visual: '🐘', speakText: 'ह से हाथी', cardColor: Color(0xFF5E60CE)),
  ];

  static const List<LearningItem> englishAlphabets = [
    LearningItem(badge: 'A', title: 'Apple', visual: '🍎', speakText: 'A for Apple', cardColor: Color(0xFFFF6B6B)),
    LearningItem(badge: 'B', title: 'Ball', visual: '⚽', speakText: 'B for Ball', cardColor: Color(0xFF2EC4B6)),
    LearningItem(badge: 'C', title: 'Cat', visual: '🐱', speakText: 'C for Cat', cardColor: Color(0xFFFFB703)),
    LearningItem(badge: 'D', title: 'Dog', visual: '🐶', speakText: 'D for Dog', cardColor: Color(0xFF5E60CE)),
    LearningItem(badge: 'E', title: 'Elephant', visual: '🐘', speakText: 'E for Elephant', cardColor: Color(0xFF4EA8DE)),
    LearningItem(badge: 'F', title: 'Fish', visual: '🐟', speakText: 'F for Fish', cardColor: Color(0xFFFF9F1C)),
    LearningItem(badge: 'G', title: 'Grapes', visual: '🍇', speakText: 'G for Grapes', cardColor: Color(0xFF06D6A0)),
    LearningItem(badge: 'H', title: 'House', visual: '🏠', speakText: 'H for House', cardColor: Color(0xFFF15BB5)),
    LearningItem(badge: 'I', title: 'Ice Cream', visual: '🍨', speakText: 'I for Ice Cream', cardColor: Color(0xFF00BBF9)),
    LearningItem(badge: 'J', title: 'Joker', visual: '🃏', speakText: 'J for Joker', cardColor: Color(0xFF8338EC)),
    LearningItem(badge: 'K', title: 'Kite', visual: '🪁', speakText: 'K for Kite', cardColor: Color(0xFFFB8500)),
    LearningItem(badge: 'L', title: 'Lion', visual: '🦁', speakText: 'L for Lion', cardColor: Color(0xFF4361EE)),
    LearningItem(badge: 'M', title: 'Mango', visual: '🥭', speakText: 'M for Mango', cardColor: Color(0xFFE63946)),
    LearningItem(badge: 'N', title: 'Nest', visual: '🪺', speakText: 'N for Nest', cardColor: Color(0xFF0096C7)),
    LearningItem(badge: 'O', title: 'Orange', visual: '🍊', speakText: 'O for Orange', cardColor: Color(0xFFFF7B00)),
    LearningItem(badge: 'P', title: 'Parrot', visual: '🦜', speakText: 'P for Parrot', cardColor: Color(0xFF2A9D8F)),
    LearningItem(badge: 'Q', title: 'Queen', visual: '👑', speakText: 'Q for Queen', cardColor: Color(0xFF9B5DE5)),
    LearningItem(badge: 'R', title: 'Rabbit', visual: '🐇', speakText: 'R for Rabbit', cardColor: Color(0xFFFF758F)),
    LearningItem(badge: 'S', title: 'Sun', visual: '☀️', speakText: 'S for Sun', cardColor: Color(0xFFFFBE0B)),
    LearningItem(badge: 'T', title: 'Tiger', visual: '🐯', speakText: 'T for Tiger', cardColor: Color(0xFF219EBC)),
    LearningItem(badge: 'U', title: 'Umbrella', visual: '☂️', speakText: 'U for Umbrella', cardColor: Color(0xFF6A4C93)),
    LearningItem(badge: 'V', title: 'Van', visual: '🚐', speakText: 'V for Van', cardColor: Color(0xFF00A8E8)),
    LearningItem(badge: 'W', title: 'Watch', visual: '⌚', speakText: 'W for Watch', cardColor: Color(0xFFE76F51)),
    LearningItem(badge: 'X', title: 'Xylophone', visual: '🎹', speakText: 'X for Xylophone', cardColor: Color(0xFF3A86FF)),
    LearningItem(badge: 'Y', title: 'Yak', visual: '🦬', speakText: 'Y for Yak', cardColor: Color(0xFF1982C4)),
    LearningItem(badge: 'Z', title: 'Zebra', visual: '🦓', speakText: 'Z for Zebra', cardColor: Color(0xFFD62828)),
  ];

  static const List<LearningItem> hindiNumbers = [
    LearningItem(badge: '१', title: 'एक', visual: '⭐', speakText: 'एक, १', cardColor: Color(0xFFFF6B6B)),
    LearningItem(badge: '२', title: 'दो', visual: '⭐⭐', speakText: 'दो, २', cardColor: Color(0xFFFF9F1C)),
    LearningItem(badge: '३', title: 'तीन', visual: '⭐⭐⭐', speakText: 'तीन, ३', cardColor: Color(0xFF06D6A0)),
    LearningItem(badge: '४', title: 'चार', visual: '⭐⭐⭐⭐', speakText: 'चार, ४', cardColor: Color(0xFF3A86FF)),
    LearningItem(badge: '५', title: 'पाँच', visual: '⭐⭐⭐⭐⭐', speakText: 'पाँच, ५', cardColor: Color(0xFF8338EC)),
    LearningItem(badge: '६', title: 'छह', visual: '🍎🍎🍎🍎🍎🍎', speakText: 'छह, ६', cardColor: Color(0xFF2EC4B6)),
    LearningItem(badge: '७', title: 'सात', visual: '🎈🎈🎈🎈🎈🎈🎈', speakText: 'सात, ७', cardColor: Color(0xFFF15BB5)),
    LearningItem(badge: '८', title: 'आठ', visual: '🌸🌸🌸🌸🌸🌸🌸🌸', speakText: 'आठ, ८', cardColor: Color(0xFFFB8500)),
    LearningItem(badge: '९', title: 'नौ', visual: '🍬🍬🍬🍬🍬🍬🍬🍬🍬', speakText: 'नौ, ९', cardColor: Color(0xFF4361EE)),
    LearningItem(badge: '१०', title: 'दस', visual: '🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟', speakText: 'दस, १०', cardColor: Color(0xFFE63946)),
  ];

  static const List<LearningItem> englishNumbers = [
    LearningItem(badge: '1', title: 'One', visual: '⭐', speakText: 'One, 1', cardColor: Color(0xFFFF6B6B)),
    LearningItem(badge: '2', title: 'Two', visual: '⭐⭐', speakText: 'Two, 2', cardColor: Color(0xFFFF9F1C)),
    LearningItem(badge: '3', title: 'Three', visual: '⭐⭐⭐', speakText: 'Three, 3', cardColor: Color(0xFF06D6A0)),
    LearningItem(badge: '4', title: 'Four', visual: '⭐⭐⭐⭐', speakText: 'Four, 4', cardColor: Color(0xFF3A86FF)),
    LearningItem(badge: '5', title: 'Five', visual: '⭐⭐⭐⭐⭐', speakText: 'Five, 5', cardColor: Color(0xFF8338EC)),
    LearningItem(badge: '6', title: 'Six', visual: '🍎🍎🍎🍎🍎🍎', speakText: 'Six, 6', cardColor: Color(0xFF2EC4B6)),
    LearningItem(badge: '7', title: 'Seven', visual: '🎈🎈🎈🎈🎈🎈🎈', speakText: 'Seven, 7', cardColor: Color(0xFFF15BB5)),
    LearningItem(badge: '8', title: 'Eight', visual: '🌸🌸🌸🌸🌸🌸🌸🌸', speakText: 'Eight, 8', cardColor: Color(0xFFFB8500)),
    LearningItem(badge: '9', title: 'Nine', visual: '🍬🍬🍬🍬🍬🍬🍬🍬🍬', speakText: 'Nine, 9', cardColor: Color(0xFF4361EE)),
    LearningItem(badge: '10', title: 'Ten', visual: '🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟', speakText: 'Ten, 10', cardColor: Color(0xFFE63946)),
  ];

  static const List<LearningItem> hindiAddition = [
    LearningItem(badge: '१ + १', title: 'बराबर २', visual: '🍎 + 🍎', speakText: 'एक और एक दो होते हैं', cardColor: Color(0xFFFF6B6B), answerBadge: '२'),
    LearningItem(badge: '२ + १', title: 'बराबर ३', visual: '⭐⭐ + ⭐', speakText: 'दो और एक तीन होते हैं', cardColor: Color(0xFFFF9F1C), answerBadge: '३'),
    LearningItem(badge: '२ + २', title: 'बराबर ४', visual: '🎈🎈 + 🎈🎈', speakText: 'दो और दो चार होते हैं', cardColor: Color(0xFF06D6A0), answerBadge: '४'),
    LearningItem(badge: '३ + २', title: 'बराबर ५', visual: '🌸🌸🌸 + 🌸🌸', speakText: 'तीन और दो पाँच होते हैं', cardColor: Color(0xFF3A86FF), answerBadge: '५'),
    LearningItem(badge: '४ + २', title: 'बराबर ६', visual: '🍬🍬🍬🍬 + 🍬🍬', speakText: 'चार और दो छह होते हैं', cardColor: Color(0xFF8338EC), answerBadge: '६'),
    LearningItem(badge: '५ + २', title: 'बराबर ७', visual: '🌟🌟🌟🌟🌟 + 🌟🌟', speakText: 'पाँच और दो सात होते हैं', cardColor: Color(0xFF2EC4B6), answerBadge: '७'),
    LearningItem(badge: '४ + ४', title: 'बराबर ८', visual: '🍎🍎🍎🍎 + 🍎🍎🍎🍎', speakText: 'चार और चार आठ होते हैं', cardColor: Color(0xFFF15BB5), answerBadge: '८'),
    LearningItem(badge: '५ + ४', title: 'बराबर ९', visual: '🎈🎈🎈🎈🎈 + 🎈🎈🎈🎈', speakText: 'पाँच और चार नौ होते हैं', cardColor: Color(0xFFFB8500), answerBadge: '९'),
  ];

  static const List<LearningItem> englishAddition = [
    LearningItem(badge: '1 + 1', title: 'Equals 2', visual: '🍎 + 🍎', speakText: 'One plus one equals two', cardColor: Color(0xFFFF6B6B), answerBadge: '2'),
    LearningItem(badge: '2 + 1', title: 'Equals 3', visual: '⭐⭐ + ⭐', speakText: 'Two plus one equals three', cardColor: Color(0xFFFF9F1C), answerBadge: '3'),
    LearningItem(badge: '2 + 2', title: 'Equals 4', visual: '🎈🎈 + 🎈🎈', speakText: 'Two plus two equals four', cardColor: Color(0xFF06D6A0), answerBadge: '4'),
    LearningItem(badge: '3 + 2', title: 'Equals 5', visual: '🌸🌸🌸 + 🌸🌸', speakText: 'Three plus two equals five', cardColor: Color(0xFF3A86FF), answerBadge: '5'),
    LearningItem(badge: '4 + 2', title: 'Equals 6', visual: '🍬🍬🍬🍬 + 🍬🍬', speakText: 'Four plus two equals six', cardColor: Color(0xFF8338EC), answerBadge: '6'),
    LearningItem(badge: '5 + 2', title: 'Equals 7', visual: '🌟🌟🌟🌟🌟 + 🌟🌟', speakText: 'Five plus two equals seven', cardColor: Color(0xFF2EC4B6), answerBadge: '7'),
    LearningItem(badge: '4 + 4', title: 'Equals 8', visual: '🍎🍎🍎🍎 + 🍎🍎🍎🍎', speakText: 'Four plus four equals eight', cardColor: Color(0xFFF15BB5), answerBadge: '8'),
    LearningItem(badge: '5 + 4', title: 'Equals 9', visual: '🎈🎈🎈🎈🎈 + 🎈🎈🎈🎈', speakText: 'Five plus four equals nine', cardColor: Color(0xFFFB8500), answerBadge: '9'),
  ];

  static const List<LearningItem> hindiWorld = [
    LearningItem(badge: 'फल', title: 'केला', visual: '🍌', speakText: 'यह केला है', cardColor: Color(0xFFFFB703)),
    LearningItem(badge: 'फल', title: 'अंगूर', visual: '🍇', speakText: 'यह अंगूर है', cardColor: Color(0xFF8338EC)),
    LearningItem(badge: 'सब्ज़ी', title: 'आलू', visual: '🥔', speakText: 'यह आलू है', cardColor: Color(0xFFFB8500)),
    LearningItem(badge: 'सब्ज़ी', title: 'गाजर', visual: '🥕', speakText: 'यह गाजर है', cardColor: Color(0xFFFF6B6B)),
    LearningItem(badge: 'जानवर', title: 'गाय', visual: '🐄', speakText: 'यह गाय है', cardColor: Color(0xFF06D6A0)),
    LearningItem(badge: 'जानवर', title: 'कुत्ता', visual: '🐕', speakText: 'यह कुत्ता है', cardColor: Color(0xFF3A86FF)),
    LearningItem(badge: 'पक्षी', title: 'मोर', visual: '🦚', speakText: 'यह मोर है', cardColor: Color(0xFF00BBF9)),
    LearningItem(badge: 'रंग', title: 'लाल रंग', visual: '❤️', speakText: 'यह लाल रंग है', cardColor: Color(0xFFE63946)),
    LearningItem(badge: 'रंग', title: 'नीला रंग', visual: '💙', speakText: 'यह नीला रंग है', cardColor: Color(0xFF4361EE)),
    LearningItem(badge: 'आकार', title: 'गोल आकार', visual: '⚪', speakText: 'यह गोल आकार है', cardColor: Color(0xFF2EC4B6)),
  ];

  static const List<LearningItem> englishWorld = [
    LearningItem(badge: 'Fruit', title: 'Banana', visual: '🍌', speakText: 'This is a Banana', cardColor: Color(0xFFFFB703)),
    LearningItem(badge: 'Fruit', title: 'Grapes', visual: '🍇', speakText: 'This is Grapes', cardColor: Color(0xFF8338EC)),
    LearningItem(badge: 'Veg', title: 'Potato', visual: '🥔', speakText: 'This is a Potato', cardColor: Color(0xFFFB8500)),
    LearningItem(badge: 'Veg', title: 'Carrot', visual: '🥕', speakText: 'This is a Carrot', cardColor: Color(0xFFFF6B6B)),
    LearningItem(badge: 'Animal', title: 'Cow', visual: '🐄', speakText: 'This is a Cow', cardColor: Color(0xFF06D6A0)),
    LearningItem(badge: 'Animal', title: 'Dog', visual: '🐕', speakText: 'This is a Dog', cardColor: Color(0xFF3A86FF)),
    LearningItem(badge: 'Bird', title: 'Peacock', visual: '🦚', speakText: 'This is a Peacock', cardColor: Color(0xFF00BBF9)),
    LearningItem(badge: 'Color', title: 'Red Color', visual: '❤️', speakText: 'This is Red Color', cardColor: Color(0xFFE63946)),
    LearningItem(badge: 'Color', title: 'Blue Color', visual: '💙', speakText: 'This is Blue Color', cardColor: Color(0xFF4361EE)),
    LearningItem(badge: 'Shape', title: 'Circle', visual: '⚪', speakText: 'This is a Circle', cardColor: Color(0xFF2EC4B6)),
  ];

  static List<LearningItem> getItems({
    required bool isHindi,
    required AppCategory category,
  }) {
    switch (category) {
      case AppCategory.alphabets:
        return isHindi ? hindiAlphabets : englishAlphabets;
      case AppCategory.numbers:
        return isHindi ? hindiNumbers : englishNumbers;
      case AppCategory.addition:
        return isHindi ? hindiAddition : englishAddition;
      case AppCategory.world:
        return isHindi ? hindiWorld : englishWorld;
    }
  }
}
