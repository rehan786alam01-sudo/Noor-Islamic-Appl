import 'dart:math';
import 'package:flutter/material.dart';
import '../data/learning_data.dart';
import '../services/voice_service.dart';
import '../widgets/cartoon_buddy.dart';

class FunGameScreen extends StatefulWidget {
  final bool isHindi;
  final AppCategory category;
  final VoiceService voiceService;

  const FunGameScreen({
    super.key,
    required this.isHindi,
    required this.category,
    required this.voiceService,
  });

  @override
  State<FunGameScreen> createState() => _FunGameScreenState();
}

class _FunGameScreenState extends State<FunGameScreen> {
  final Random _random = Random();
  late LearningItem _targetItem;
  late List<LearningItem> _options;
  int _score = 0;
  CartoonMood _mood = CartoonMood.idle;
  late String _buddyMessage;
  bool _isLocked = false;

  List<LearningItem> get _pool =>
      LearningData.getItems(isHindi: widget.isHindi, category: widget.category);

  String _choiceText(LearningItem item) {
    if (widget.category == AppCategory.addition && item.answerBadge != null) {
      return item.answerBadge!;
    }
    if (widget.category == AppCategory.world) {
      return item.title;
    }
    return item.badge;
  }

  @override
  void initState() {
    super.initState();
    _buddyMessage = widget.isHindi
        ? 'सही जवाब छूओ और स्टार पाओ!'
        : 'Tap the right answer and win stars!';
    _setupRound(announce: true);
  }

  void _setupRound({required bool announce}) {
    final List<LearningItem> copy = List<LearningItem>.from(_pool)..shuffle(_random);
    _targetItem = copy.first;
    _options = copy.take(3).toList()..shuffle(_random);
    _isLocked = false;

    String question;
    if (widget.category == AppCategory.addition) {
      question = widget.isHindi
          ? '${_targetItem.badge} कितना होगा?'
          : 'How much is ${_targetItem.badge}?';
    } else if (widget.category == AppCategory.numbers) {
      question = widget.isHindi
          ? 'यह कितने हैं? सही गिनती छूओ!'
          : 'Count and tap the right number!';
    } else if (widget.category == AppCategory.world) {
      question = widget.isHindi
          ? 'यह कौन है? सही नाम छूओ!'
          : 'Tap the right name for this picture!';
    } else {
      question = widget.isHindi
          ? '${_targetItem.title} किससे शुरू होता है?'
          : 'Which letter starts ${_targetItem.title}?';
    }

    setState(() {
      _mood = CartoonMood.speaking;
      _buddyMessage = question;
    });

    if (announce) {
      widget.voiceService.speak(question, isHindi: widget.isHindi);
    }
  }

  Future<void> _handleChoice(LearningItem chosen) async {
    if (_isLocked) return;

    if (_choiceText(chosen) == _choiceText(_targetItem)) {
      setState(() {
        _isLocked = true;
        _score += 1;
        _mood = CartoonMood.celebrating;
        final List<String> lines = widget.isHindi
            ? LearningData.hindiPraiseLines
            : LearningData.englishPraiseLines;
        _buddyMessage = lines[_random.nextInt(lines.length)];
      });

      await widget.voiceService.speakPraise(_buddyMessage, isHindi: widget.isHindi);
      if (!mounted) return;
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      _setupRound(announce: true);
    } else {
      setState(() {
        _mood = CartoonMood.encouraging;
        _buddyMessage = widget.isHindi
            ? 'कोई बात नहीं, फिर से ध्यान से देखो!'
            : 'No worries, look closely and try again!';
      });
      await widget.voiceService.speak(_buddyMessage, isHindi: widget.isHindi);
      if (!mounted) return;
      setState(() {
        _mood = CartoonMood.idle;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final String promptDisplay = widget.category == AppCategory.addition
        ? '${_targetItem.badge} = ?'
        : (widget.category == AppCategory.world ? _targetItem.visual : '${_targetItem.visual}  ${_targetItem.title}');

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6B6B),
        foregroundColor: Colors.white,
        title: Text(
          widget.isHindi ? 'मज़ेदार खेल' : 'Fun Game',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.22),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '⭐ $_score',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          CartoonBuddy(mood: _mood, message: _buddyMessage),
          const SizedBox(height: 8),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  promptDisplay,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: widget.category == AppCategory.addition ? 40 : 34,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: _options.map((item) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: InkWell(
                        onTap: () => _handleChoice(item),
                        borderRadius: BorderRadius.circular(22),
                        child: Container(
                          height: 130,
                          decoration: BoxDecoration(
                            color: item.cardColor,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: item.cardColor.withOpacity(0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Text(
                            _choiceText(item),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
