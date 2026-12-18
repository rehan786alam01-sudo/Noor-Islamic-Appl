import 'dart:async';
import 'dart:math';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

typedef MemoryLetterMap = Map<String, String>;

enum MemoryDifficulty {
  easy('आसान', 4, 2), // 4 कार्ड = 2 जोड़े
  medium('मध्यम', 6, 2), // 6 कार्ड = 3 जोड़े
  hard('कठिन', 14, 3); // 14 कार्ड = 7 जोड़े

  final String hindiLabel;
  final int cardCount;
  final int crossAxisCount;

  const MemoryDifficulty(this.hindiLabel, this.cardCount, this.crossAxisCount);
}

class MemoryLetterPool {
  static const List<MemoryLetterMap> letters = <MemoryLetterMap>[
    <String, String>{'ar': 'ا', 'hi': 'अलिफ़'},
    <String, String>{'ar': 'ب', 'hi': 'बा'},
    <String, String>{'ar': 'ت', 'hi': 'ता'},
    <String, String>{'ar': 'ث', 'hi': 'सा'},
    <String, String>{'ar': 'ج', 'hi': 'जीम'},
    <String, String>{'ar': 'ح', 'hi': 'हा'},
    <String, String>{'ar': 'خ', 'hi': 'ख़ा'},
    <String, String>{'ar': 'د', 'hi': 'दाल'},
    <String, String>{'ar': 'ذ', 'hi': 'ज़ाल'},
    <String, String>{'ar': 'ر', 'hi': 'रा'},
    <String, String>{'ar': 'ز', 'hi': 'ज़ा'},
    <String, String>{'ar': 'س', 'hi': 'सीन'},
    <String, String>{'ar': 'ش', 'hi': 'शीन'},
    <String, String>{'ar': 'ص', 'hi': 'स्वाद'},
    <String, String>{'ar': 'ض', 'hi': 'ज़्वाद'},
    <String, String>{'ar': 'ط', 'hi': 'तोआ'},
    <String, String>{'ar': 'ظ', 'hi': 'ज़ोआ'},
    <String, String>{'ar': 'ع', 'hi': 'ऐन'},
    <String, String>{'ar': 'غ', 'hi': 'ग़ैन'},
    <String, String>{'ar': 'ف', 'hi': 'फ़ा'},
    <String, String>{'ar': 'ق', 'hi': 'क़ाफ़'},
    <String, String>{'ar': 'ك', 'hi': 'काफ़'},
    <String, String>{'ar': 'ل', 'hi': 'लाम'},
    <String, String>{'ar': 'م', 'hi': 'मीम'},
    <String, String>{'ar': 'ن', 'hi': 'नून'},
    <String, String>{'ar': 'و', 'hi': 'वाव'},
    <String, String>{'ar': 'ه', 'hi': 'हा'},
    <String, String>{'ar': 'ي', 'hi': 'या'},
  ];
}

class _MemoryCardModel {
  final int uid;
  final String letterId;
  final String arabic;
  final String hindiName;
  bool isRevealed;
  bool isMatched;

  _MemoryCardModel({
    required this.uid,
    required this.letterId,
    required this.arabic,
    required this.hindiName,
    required this.isRevealed,
    required this.isMatched,
  });
}

class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key});

  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {
  MemoryDifficulty? _selectedDifficulty;
  List<_MemoryCardModel> _cards = <_MemoryCardModel>[];
  final List<int> _openIndices = <int>[];
  bool _isChecking = false;
  Timer? _flipBackTimer;

  @override
  void dispose() {
    _flipBackTimer?.cancel();
    super.dispose();
  }

  void _startGame(MemoryDifficulty difficulty) {
    _flipBackTimer?.cancel();
    final Random random = Random();
    final List<MemoryLetterMap> pool =
        List<MemoryLetterMap>.from(MemoryLetterPool.letters)..shuffle(random);

    final int pairCount = difficulty.cardCount ~/ 2;
    final List<_MemoryCardModel> deck = <_MemoryCardModel>[];
    int uidCounter = 0;

    for (int i = 0; i < pairCount; i++) {
      final MemoryLetterMap item = pool[i];
      final String id = item['ar']!;
      final String ar = item['ar']!;
      final String hi = item['hi']!;

      deck.add(
        _MemoryCardModel(
          uid: uidCounter++,
          letterId: id,
          arabic: ar,
          hindiName: hi,
          isRevealed: false,
          isMatched: false,
        ),
      );
      deck.add(
        _MemoryCardModel(
          uid: uidCounter++,
          letterId: id,
          arabic: ar,
          hindiName: hi,
          isRevealed: false,
          isMatched: false,
        ),
      );
    }

    deck.shuffle(random);

    setState(() {
      _selectedDifficulty = difficulty;
      _cards = deck;
      _openIndices.clear();
      _isChecking = false;
    });
  }

  void _onCardTap(int index) {
    if (_isChecking) return;
    final _MemoryCardModel card = _cards[index];
    if (card.isMatched || card.isRevealed) return;

    setState(() {
      card.isRevealed = true;
      _openIndices.add(index);
    });

    if (_openIndices.length == 2) {
      final int firstIdx = _openIndices[0];
      final int secondIdx = _openIndices[1];
      final _MemoryCardModel firstCard = _cards[firstIdx];
      final _MemoryCardModel secondCard = _cards[secondIdx];

      if (firstCard.letterId == secondCard.letterId) {
        setState(() {
          firstCard.isMatched = true;
          secondCard.isMatched = true;
          _openIndices.clear();
        });
      } else {
        _isChecking = true;
        _flipBackTimer = Timer(const Duration(milliseconds: 750), () {
          if (!mounted) return;
          setState(() {
            firstCard.isRevealed = false;
            secondCard.isRevealed = false;
            _openIndices.clear();
            _isChecking = false;
          });
        });
      }
    }
  }

  bool get _isAllMatched =>
      _cards.isNotEmpty && _cards.every((_MemoryCardModel c) => c.isMatched);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Color(0xFF4FC3F7),
              Color(0xFFE1F5FE),
              Color(0xFFE8F5E9),
            ],
          ),
        ),
        child: SafeArea(
          child: _selectedDifficulty == null
              ? _buildDifficultyMenu()
              : _buildGameBoard(),
        ),
      ),
    );
  }

  Widget _buildDifficultyMenu() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Text(
          'याददाश्त खेल',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'अपनी पसन्द चुनिये',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1565C0),
          ),
        ),
        const SizedBox(height: 28),
        for (final MemoryDifficulty level in MemoryDifficulty.values)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: InkWell(
              onTap: () => _startGame(level),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 210,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE53935),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.amberAccent, width: 2.5),
                  boxShadow: const <BoxShadow>[
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  level.hindiLabel,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGameBoard() {
    final MemoryDifficulty diff = _selectedDifficulty!;
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'याददाश्त खेल (${diff.hindiLabel})',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),
              IconButton(
                onPressed: () => _startGame(diff),
                icon: const Icon(
                  Icons.refresh,
                  size: 28,
                  color: Color(0xFF0D47A1),
                ),
                tooltip: 'दोबारा शुरू करें',
              ),
            ],
          ),
        ),
        if (_isAllMatched)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.green.shade700,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'शाबाश! सभी अक्षर मिल गए',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: GridView.builder(
              itemCount: _cards.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: diff.crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (BuildContext context, int index) {
                final _MemoryCardModel card = _cards[index];

                if (card.isMatched) {
                  return const SizedBox.shrink();
                }

                final bool showFront = card.isRevealed;
                return GestureDetector(
                  onTap: () => _onCardTap(index),
                  child: Container(
                    decoration: BoxDecoration(
                      color: showFront
                          ? const Color(0xFFFFFDE7)
                          : const Color(0xFFFFCA28),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: showFront
                            ? const Color(0xFF2E7D32)
                            : const Color(0xFFF57F17),
                        width: 3,
                      ),
                      boxShadow: const <BoxShadow>[
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: showFront
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Text(
                                card.arabic,
                                textDirection: TextDirection.rtl,
                                style: const TextStyle(
                                  fontSize: 44,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1B5E20),
                                ),
                              ),
                              Text(
                                card.hindiName,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          )
                        : const Text(
                            '?',
                            style: TextStyle(
                              fontSize: 46,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                  ),
                );
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () {
              _flipBackTimer?.cancel();
              setState(() {
                _selectedDifficulty = null;
                _cards.clear();
                _openIndices.clear();
                _isChecking = false;
              });
            },
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF29B6F6),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: const <BoxShadow>[
                  BoxShadow(color: Colors.black26, blurRadius: 5),
                ],
              ),
              child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
            ),
          ),
        ),
      ],
    );
  }
}
