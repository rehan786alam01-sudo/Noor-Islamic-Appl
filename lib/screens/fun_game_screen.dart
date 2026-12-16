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
  AppCategory _category = AppCategory.alphabets;
  CartoonMood _mood = CartoonMood.idle;
  String _buddyMessage = 'नमस्ते! किसी कार्ड को छूओ, मैं बोलकर बताऊँगा!';
  String? _activeKey;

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
      LearningData.getItems(isHindi: _isHindi, category: _category);

  String _categoryLabel(AppCategory cat) {
    switch (cat) {
      case AppCategory.alphabets:
        return _isHindi ? 'अक्षर' : 'ABC';
      case AppCategory.numbers:
        return _isHindi ? 'गिनती' : '1–10';
      case AppCategory.addition:
        return _isHindi ? 'जोड़' : 'Add +';
      case AppCategory.world:
        return _isHindi ? 'दुनिया' : 'World';
    }
  }

  void _switchLanguage(bool hindi) {
    setState(() {
      _isHindi = hindi;
      _activeKey = null;
      _mood = CartoonMood.speaking;
      _buddyMessage = _isHindi
          ? 'अब हिंदी में सीखते हैं! किसी कार्ड को छूओ!'
          : 'Now learning in English! Tap any card!';
    });
    _voiceService.speak(_buddyMessage, isHindi: _isHindi);
  }

  void _switchCategory(AppCategory newCategory) {
    setState(() {
      _category = newCategory;
      _activeKey = null;
      _mood = CartoonMood.speaking;
      _buddyMessage = _isHindi
          ? '${_categoryLabel(newCategory)} शुरू करते हैं!'
          : 'Let us learn ${_categoryLabel(newCategory)}!';
    });
    _voiceService.speak(_buddyMessage, isHindi: _isHindi);
  }

  Future<void> _onItemTap(LearningItem item) async {
    setState(() {
      _activeKey = '${item.badge}_${item.title}';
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
          category: _category,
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
                  child: _TopPillButton(
                    label: 'हिंदी (अ–ह)',
                    selected: _isHindi,
                    activeColor: const Color(0xFF3A86FF),
                    onTap: () => _switchLanguage(true),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _TopPillButton(
                    label: 'English (A–Z)',
                    selected: !_isHindi,
                    activeColor: const Color(0xFF3A86FF),
                    onTap: () => _switchLanguage(false),
                  ),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: AppCategory.values.map((cat) {
                final bool selected = _category == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _TopPillButton(
                    label: _categoryLabel(cat),
                    selected: selected,
                    activeColor: const Color(0xFF06D6A0),
                    onTap: () => _switchCategory(cat),
                  ),
                );
              }).toList(),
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
                childAspectRatio: 1.02,
              ),
              itemCount: _currentItems.length,
              itemBuilder: (context, index) {
                final LearningItem item = _currentItems[index];
                final bool isSelected = _activeKey == '${item.badge}_${item.title}';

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
                          color: item.cardColor.withOpacity(0.32),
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
                          item.badge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.visual,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 28),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.title,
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

class _TopPillButton extends StatelessWidget {
  final String label;
  final bool selected;
  final Color activeColor;
  final VoidCallback onTap;

  const _TopPillButton({
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? activeColor : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: activeColor, width: 2),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: selected ? Colors.white : activeColor,
          ),
        ),
      ),
    );
  }
}


