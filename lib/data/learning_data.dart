import 'package:flutter/material.dart';

class LearningItem {
  final String letter;
  final String word;
  final String emoji;
  final String speakText;
  final Color cardColor;
  final String? imageAsset;

  const LearningItem({
    required this.letter,
    required this.word,
    required this.emoji,
    required this.speakText,
    required this.cardColor,
    this.imageAsset,
  });
}

class LearningData {
  static const List<LearningItem> englishAlphabets = [
    LearningItem(letter: 'A', word: 'Apple', emoji: '🍎', speakText: 'A for Apple', cardColor: Color(0xFFFF6B6B)),
    LearningItem(letter: 'B', word: 'Ball', emoji: '⚽', speakText: 'B for Ball', cardColor: Color(0xFF4ECDC4)),
    LearningItem(letter: 'C', word: 'Cat', emoji: '🐱', speakText: 'C for Cat', cardColor: Color(0xFFFFBE0B)),
    LearningItem(letter: 'D', word: 'Dog', emoji: '🐶', speakText: 'D for Dog', cardColor: Color(0xFF5E60CE)),
    LearningItem(letter: 'E', word: 'Elephant', emoji: '🐘', speakText: 'E for Elephant', cardColor: Color(0xFF48CAE4)),
    LearningItem(letter: 'F', word: 'Fish', emoji: '🐟', speakText: 'F for Fish', cardColor: Color(0xFFFF9F1C)),
    LearningItem(letter: 'G', word: 'Grapes', emoji: '🍇', speakText: 'G for Grapes', cardColor: Color(0xFF8338EC)),
    LearningItem(letter: 'H', word: 'Hen', emoji: '🐔', speakText: 'H for Hen', cardColor: Color(0xFFE63946)),
    LearningItem(letter: 'I', word: 'Ice Cream', emoji: '🍦', speakText: 'I for Ice Cream', cardColor: Color(0xFFFF758F)),
    LearningItem(letter: 'J', word: 'Jug', emoji: '🫗', speakText: 'J for Jug', cardColor: Color(0xFF2EC4B6)),
    LearningItem(letter: 'K', word: 'Kite', emoji: '🪁', speakText: 'K for Kite', cardColor: Color(0xFF3A86FF)),
    LearningItem(letter: 'L', word: 'Lion', emoji: '🦁', speakText: 'L for Lion', cardColor: Color(0xFFF77F00)),
    LearningItem(letter: 'M', word: 'Monkey', emoji: '🐒', speakText: 'M for Monkey', cardColor: Color(0xFF9B5DE5)),
    LearningItem(letter: 'N', word: 'Nest', emoji: '🪺', speakText: 'N for Nest', cardColor: Color(0xFF00BBF9)),
    LearningItem(letter: 'O', word: 'Orange', emoji: '🍊', speakText: 'O for Orange', cardColor: Color(0xFFFB5607)),
    LearningItem(letter: 'P', word: 'Parrot', emoji: '🦜', speakText: 'P for Parrot', cardColor: Color(0xFF06D6A0)),
    LearningItem(letter: 'Q', word: 'Queen', emoji: '👑', speakText: 'Q for Queen', cardColor: Color(0xFFD90429)),
    LearningItem(letter: 'R', word: 'Rabbit', emoji: '🐰', speakText: 'R for Rabbit', cardColor: Color(0xFFFF8FA3)),
    LearningItem(letter: 'S', word: 'Sun', emoji: '☀️', speakText: 'S for Sun', cardColor: Color(0xFFFFB703)),
    LearningItem(letter: 'T', word: 'Tiger', emoji: '🐯', speakText: 'T for Tiger', cardColor: Color(0xFFFB8500)),
    LearningItem(letter: 'U', word: 'Umbrella', emoji: '☂️', speakText: 'U for Umbrella', cardColor: Color(0xFF7209B7)),
    LearningItem(letter: 'V', word: 'Van', emoji: '🚐', speakText: 'V for Van', cardColor: Color(0xFF4361EE)),
    LearningItem(letter: 'W', word: 'Watch', emoji: '⌚', speakText: 'W for Watch', cardColor: Color(0xFF0096C7)),
    LearningItem(letter: 'X', word: 'Xylophone', emoji: '🎶', speakText: 'X for Xylophone', cardColor: Color(0xFFE07A5F)),
    LearningItem(letter: 'Y', word: 'Yak', emoji: '🐂', speakText: 'Y for Yak', cardColor: Color(0xFF3D5A80)),
    LearningItem(letter: 'Z', word: 'Zebra', emoji: '🦓', speakText: 'Z for Zebra', cardColor: Color(0xFF2B2D42)),
  ];

  static const List<LearningItem> hindiAlphabets = [
    LearningItem(letter: 'अ', word: 'अनार', emoji: '🍎', speakText: 'अ से अनार', cardColor: Color(0xFFFF6B6B)),
    LearningItem(letter: 'आ', word: 'आम', emoji: '🥭', speakText: 'आ से आम', cardColor: Color(0xFFFFBE0B)),
    LearningItem(letter: 'इ', word: 'इमली', emoji: '🌿', speakText: 'इ से इमली', cardColor: Color(0xFF2EC4B6)),
    LearningItem(letter: 'ई', word: 'ईख', emoji: '🎋', speakText: 'ई से ईख', cardColor: Color(0xFF06D6A0)),
    LearningItem(letter: 'उ', word: 'उल्लू', emoji: '🦉', speakText: 'उ से उल्लू', cardColor: Color(0xFF5E60CE)),
    LearningItem(letter: 'ऊ', word: 'ऊन', emoji: '🧶', speakText: 'ऊ से ऊन', cardColor: Color(0xFFFF758F)),
    LearningItem(letter: 'ए', word: 'एड़ी', emoji: '🦶', speakText: 'ए से एड़ी', cardColor: Color(0xFF48CAE4)),
    LearningItem(letter: 'ऐ', word: 'ऐनक', emoji: '👓', speakText: 'ऐ से ऐनक', cardColor: Color(0xFF3A86FF)),
    LearningItem(letter: 'ओ', word: 'ओखली', emoji: '🥣', speakText: 'ओ से ओखली', cardColor: Color(0xFFFF9F1C)),
    LearningItem(letter: 'औ', word: 'औरत', emoji: '👩', speakText: 'औ से औरत', cardColor: Color(0xFF9B5DE5)),
    LearningItem(letter: 'क', word: 'कबूतर', emoji: '🕊️', speakText: 'क से कबूतर', cardColor: Color(0xFF00BBF9)),
    LearningItem(letter: 'ख', word: 'खरगोश', emoji: '🐰', speakText: 'ख से खरगोश', cardColor: Color(0xFFFF8FA3)),
    LearningItem(letter: 'ग', word: 'गमला', emoji: '🪴', speakText: 'ग से गमला', cardColor: Color(0xFF06D6A0)),
    LearningItem(letter: 'घ', word: 'घड़ी', emoji: '⏰', speakText: 'घ से घड़ी', cardColor: Color(0xFFF77F00)),
    LearningItem(letter: 'च', word: 'चम्मच', emoji: '🥄', speakText: 'च से चम्मच', cardColor: Color(0xFF4ECDC4)),
    LearningItem(letter: 'छ', word: 'छतरी', emoji: '☂️', speakText: 'छ से छतरी', cardColor: Color(0xFF7209B7)),
    LearningItem(letter: 'ज', word: 'जहाज', emoji: '🚢', speakText: 'ज से जहाज', cardColor: Color(0xFF4361EE)),
    LearningItem(letter: 'झ', word: 'झंडा', emoji: '🇮🇳', speakText: 'झ से झंडा', cardColor: Color(0xFFFB5607)),
    LearningItem(letter: 'ट', word: 'टमाटर', emoji: '🍅', speakText: 'ट से टमाटर', cardColor: Color(0xFFE63946)),
    LearningItem(letter: 'ठ', word: 'ठेला', emoji: '🛒', speakText: 'ठ से ठेला', cardColor: Color(0xFF0096C7)),
    LearningItem(letter: 'ड', word: 'डमरू', emoji: '🥁', speakText: 'ड से डमरू', cardColor: Color(0xFFFFB703)),
    LearningItem(letter: 'ढ', word: 'ढोलक', emoji: '🪘', speakText: 'ढ से ढोलक', cardColor: Color(0xFFFB8500)),
    LearningItem(letter: 'त', word: 'तरबूज', emoji: '🍉', speakText: 'त से तरबूज', cardColor: Color(0xFF2EC4B6)),
    LearningItem(letter: 'थ', word: 'थर्मस', emoji: '🧴', speakText: 'थ से थर्मस', cardColor: Color(0xFF3D5A80)),
    LearningItem(letter: 'द', word: 'दवात', emoji: '🖋️', speakText: 'द से दवात', cardColor: Color(0xFF8338EC)),
    LearningItem(letter: 'ध', word: 'धनुष', emoji: '🏹', speakText: 'ध से धनुष', cardColor: Color(0xFFD90429)),
    LearningItem(letter: 'न', word: 'नल', emoji: '🚰', speakText: 'न से नल', cardColor: Color(0xFF00BBF9)),
    LearningItem(letter: 'प', word: 'पतंग', emoji: '🪁', speakText: 'प से पतंग', cardColor: Color(0xFF3A86FF)),
    LearningItem(letter: 'फ', word: 'फल', emoji: '🍇', speakText: 'फ से फल', cardColor: Color(0xFF9B5DE5)),
    LearningItem(letter: 'ब', word: 'बत्तख', emoji: '🦆', speakText: 'ब से बत्तख', cardColor: Color(0xFFFFBE0B)),
    LearningItem(letter: 'भ', word: 'भालू', emoji: '🐻', speakText: 'भ से भालू', cardColor: Color(0xFFE07A5F)),
    LearningItem(letter: 'म', word: 'मछली', emoji: '🐟', speakText: 'म से मछली', cardColor: Color(0xFF48CAE4)),
    LearningItem(letter: 'य', word: 'यज्ञ', emoji: '🔥', speakText: 'य से यज्ञ', cardColor: Color(0xFFFF6B6B)),
    LearningItem(letter: 'र', word: 'रथ', emoji: '🛞', speakText: 'र से रथ', cardColor: Color(0xFFF77F00)),
    LearningItem(letter: 'ल', word: 'लट्टू', emoji: '🪀', speakText: 'ल से लट्टू', cardColor: Color(0xFF06D6A0)),
    LearningItem(letter: 'व', word: 'वन', emoji: '🌳', speakText: 'व से वन', cardColor: Color(0xFF2EC4B6)),
    LearningItem(letter: 'श', word: 'शेर', emoji: '🦁', speakText: 'श से शेर', cardColor: Color(0xFFFB8500)),
    LearningItem(letter: 'स', word: 'सेब', emoji: '🍏', speakText: 'स से सेब', cardColor: Color(0xFF4ECDC4)),
    LearningItem(letter: 'ह', word: 'हाथी', emoji: '🐘', speakText: 'ह से हाथी', cardColor: Color(0xFF5E60CE)),
  ];

  static const List<String> hindiPraiseLines = [
    'वाह! शाबाश बच्चे, बहुत अच्छे!',
    'ओए जीत गया! कमाल कर दिया, आगे बढ़ो!',
    'बहुत बढ़िया! तुम तो सुपर स्टार हो!',
    'शाबाश! बिल्कुल सही, चलो अगला सीखते हैं!',
  ];

  static const List<String> englishPraiseLines = [
    'Yay! You did it! Great job, keep going!',
    'Awesome! Super star! Let us learn more!',
    'Woohoo! You won! Very good!',
    'Fantastic! That is right, keep shining!',
  ];
}
