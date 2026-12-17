import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/islamic_data.dart';

class QaidaLettersScreen extends StatefulWidget {
  const QaidaLettersScreen({super.key});

  @override
  State<QaidaLettersScreen> createState() => _QaidaLettersScreenState();
}

class _QaidaLettersScreenState extends State<QaidaLettersScreen> {
  final FlutterTts _tts = FlutterTts();
  int _selectedIndex = 0;
  bool _isAutoPlaying = false;
  bool _isRepeatCurrent = false;
  Timer? _autoTimer;

  static const List<Color> _letterColors = <Color>[
    Color(0xFFC2185B),
    Color(0xFF1565C0),
    Color(0xFF2E7D32),
    Color(0xFFEF6C00),
    Color(0xFF6A1B9A),
    Color(0xFF00838F),
    Color(0xFFD84315),
  ];

  static const List<Color> _cardBgColors = <Color>[
    Color(0xFFFFF0F5),
    Color(0xFFEBF5FF),
    Color(0xFFECFDF3),
    Color(0xFFFFF7ED),
    Color(0xFFF5F3FF),
    Color(0xFFECFEFF),
    Color(0xFFFEF2F2),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('hi-IN');
      await _tts.setSpeechRate(0.40);
      await _tts.setPitch(1.0);
    } catch (_) {}
  }

  Future<void> _speakLetter(int index) async {
    final QaidaLetterItem item = IslamicData.bigLetters[index];
    try {
      await _tts.stop();
      await _tts.setLanguage('hi-IN');
      await _tts.speak(item.hindiName);
    } catch (_) {}
  }

  void _onTapLetter(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _speakLetter(index);
  }

  void _startAutoPlay() {
    _autoTimer?.cancel();
    setState(() {
      _isAutoPlaying = true;
    });
    _speakLetter(_selectedIndex);

    _autoTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (!mounted) return;
      if (_isRepeatCurrent) {
        _speakLetter(_selectedIndex);
      } else {
        final int total = IslamicData.bigLetters.length;
        setState(() {
          _selectedIndex = (_selectedIndex + 1) % total;
        });
        _speakLetter(_selectedIndex);
      }
    });
  }

  void _stopAutoPlay() {
    _autoTimer?.cancel();
    _tts.stop();
    setState(() {
      _isAutoPlaying = false;
    });
  }

  void _nextLetter() {
    final int total = IslamicData.bigLetters.length;
    setState(() {
      _selectedIndex = (_selectedIndex + 1) % total;
    });
    _speakLetter(_selectedIndex);
  }

  void _prevLetter() {
    final int total = IslamicData.bigLetters.length;
    setState(() {
      _selectedIndex = (_selectedIndex - 1 + total) % total;
    });
    _speakLetter(_selectedIndex);
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<QaidaLetterItem> letters = IslamicData.bigLetters;
    final QaidaLetterItem active = letters[_selectedIndex];
    final Color activeColor = _letterColors[_selectedIndex % _letterColors.length];

    return Scaffold(
      backgroundColor: const Color(0xFFE8F6FD),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E7490),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'तख़्ती 1 — मुफ़्रदात (अलिफ़ से या तक)',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: Column(
        children: <Widget>[
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: activeColor, width: 3),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: activeColor.withOpacity(0.18),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: InkWell(
              onTap: () => _speakLetter(_selectedIndex),
              borderRadius: BorderRadius.circular(18),
              child: Column(
                children: <Widget>[
                  Text(
                    active.arabic,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontSize: 84,
                      fontWeight: FontWeight.w900,
                      color: activeColor,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    active.hindiName,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    active.tipHindi,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.92,
                ),
                itemCount: letters.length,
                itemBuilder: (BuildContext context, int i) {
                  final QaidaLetterItem item = letters[i];
                  final bool isSelected = i == _selectedIndex;
                  final Color textColor = _letterColors[i % _letterColors.length];
                  final Color bgColor = _cardBgColors[i % _cardBgColors.length];

                  return InkWell(
                    onTap: () => _onTapLetter(i),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected ? textColor : bgColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? const Color(0xFFFBBF24) : textColor.withOpacity(0.55),
                          width: isSelected ? 3 : 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            item.hindiName,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: isSelected ? Colors.white : const Color(0xFF1E293B),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.arabic,
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w900,
                              color: isSelected ? Colors.white : textColor,
                              height: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF0E7490),
              border: Border(
                top: BorderSide(color: Color(0xFFFBBF24), width: 2),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  _ControlCircleButton(
                    icon: Icons.skip_previous_rounded,
                    label: 'पीछे',
                    color: const Color(0xFF16A34A),
                    onTap: _prevLetter,
                  ),
                  _ControlCircleButton(
                    icon: _isAutoPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                    label: _isAutoPlaying ? 'रोकें' : 'चलाएँ',
                    color: _isAutoPlaying ? const Color(0xFFDC2626) : const Color(0xFF22C55E),
                    onTap: _isAutoPlaying ? _stopAutoPlay : _startAutoPlay,
                  ),
                  _ControlCircleButton(
                    icon: Icons.repeat_one_rounded,
                    label: _isRepeatCurrent ? 'रिपीट ON' : 'रिपीट OFF',
                    color: _isRepeatCurrent ? const Color(0xFFF59E0B) : const Color(0xFF475569),
                    onTap: () {
                      setState(() {
                        _isRepeatCurrent = !_isRepeatCurrent;
                      });
                    },
                  ),
                  _ControlCircleButton(
                    icon: Icons.skip_next_rounded,
                    label: 'आगे',
                    color: const Color(0xFF16A34A),
                    onTap: _nextLetter,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlCircleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ControlCircleButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFFBBF24), width: 2),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
