import 'package:flutter/material.dart';
import '../data/learning_data.dart';
import '../services/voice_service.dart';
import '../widgets/cartoon_buddy.dart';
import 'fun_game_screen.dart';

class HomeLearnScreen extends StatefulWidget {
  const HomeLearnScreen({super.key});

  @override
  State<HomeLearnScreen> createState() => _HomeLearnScreenState();
}

class _HomeLearnScreenState extends State<HomeLearnScreen> {
  final VoiceService _voiceService = VoiceService();
  bool _isHindi = true;
  CartoonMood _mood = CartoonMood.idle;
  String _buddyMessage = 'नमस्ते! किसी अक्षर या चित्र को छूओ, मैं बोलकर बताऊँगा!';
  String? _activeLetter;

  @override
  void initState() {
    super.initState();
    _voiceService.init();
  }

  @override
  void dispose() {
    _voiceService.dispose();
    super.dispose();
  }

  List<LearningItem> get _currentItems =>
      _isHindi ? LearningData.hindiAlphabets : LearningData.englishAlphabets;

  void _switchLanguage(bool hindi) {
    setState(() {
      _isHindi = hindi;
      _activeLetter = null;
      _mood = CartoonMood.speaking;
      _buddyMessage = _isHindi
          ? 'अब हिंदी सीखते हैं! अक्षर छूओ!'
          : 'Now let us learn English! Tap a letter!';
    });
    _voiceService.speak(_buddyMessage, isHindi: _isHindi);
  }

  Future<void> _onItemTap(LearningItem item) async {
    setState(() {
      _activeLetter = item.letter;
      _mood = CartoonMood.speaking;
      _buddyMessage = _isHindi
          ? '${item.speakText} — बहुत बढ़िया!'
          : '${item.speakText} — Awesome!';
    });

    await _voiceService.speak(item.speakText, isHindi: _isHindi);

    if (!mounted) return;
    setState(() {
      _mood = CartoonMood.celebrating;
    });
  }

  void _openFunGame() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FunGameScreen(
          isHindi: _isHindi,
          voiceService: _voiceService,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6B6B),
        foregroundColor: Colors.white,
        title: const Text(
          'Baby Kit',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22),
        ),
        actions: [
          TextButton.icon(
            onPressed: _openFunGame,
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            icon: const Icon(Icons.celebration),
            label: Text(
              _isHindi ? 'खेल' : 'Game',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
            child: Row(
              children: [
                Expanded(
                  child: _LangButton(
                    label: 'हिंदी (अ–ह)',
                    selected: _isHindi,
                    onTap: () => _switchLanguage(true),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _LangButton(
                    label: 'English (A–Z)',
                    selected: !_isHindi,
                    onTap: () => _switchLanguage(false),
                  ),
                ),
              ],
            ),
          ),
          CartoonBuddy(mood: _mood, message: _buddyMessage),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.05,
              ),
              itemCount: _currentItems.length,
              itemBuilder: (context, index) {
                final LearningItem item = _currentItems[index];
                final bool isSelected = _activeLetter == item.letter;

                return InkWell(
                  onTap: () => _onItemTap(item),
                  borderRadius: BorderRadius.circular(22),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: item.cardColor,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.transparent,
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: item.cardColor.withValues(alpha: 0.32),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.letter,
                          style: const TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.emoji,
                          style: const TextStyle(fontSize: 38),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.word,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LangButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LangButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF3A86FF) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFF3A86FF), width: 2),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: selected ? Colors.white : const Color(0xFF3A86FF),
          ),
        ),
      ),
    );
  }
}
