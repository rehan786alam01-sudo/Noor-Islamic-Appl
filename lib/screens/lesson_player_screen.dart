import 'dart:async';
import 'package:flutter/material.dart';
import '../models/lesson_item.dart';
import '../registry/lesson_registry.dart';

class CategoryLessonsScreen extends StatelessWidget {
  final LessonCategoryInfo category;
  final bool useHindi;

  const CategoryLessonsScreen({
    super.key,
    required this.category,
    required this.useHindi,
  });

  @override
  Widget build(BuildContext context) {
    final List<LessonItem> lessons = LessonRegistry.getLessons(category.key);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(useHindi ? category.titleHindi : category.titleEnglish),
      ),
      body: lessons.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  useHindi
                      ? 'इस भाग में लेसन अभी जोड़े जाने हैं।'
                      : 'Lessons for this section will be added shortly.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: lessons.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (BuildContext context, int index) {
                final LessonItem item = lessons[index];
                final String? arabic = item.arabic;

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: scheme.primary,
                      foregroundColor: scheme.onPrimary,
                      child: Text('${index + 1}'),
                    ),
                    title: Text(
                      useHindi ? item.titleHindi : item.titleEnglish,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: (arabic != null && arabic.isNotEmpty)
                        ? Text(
                            arabic,
                            textDirection: TextDirection.rtl,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : null,
                    trailing: const Icon(Icons.play_circle_outline),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => LessonPlayerScreen(
                            lessons: lessons,
                            initialIndex: index,
                            useHindi: useHindi,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class LessonTileData {
  final String arabic;
  final String labelHindi;
  final String labelEnglish;
  final Color color;

  const LessonTileData({
    required this.arabic,
    required this.labelHindi,
    required this.labelEnglish,
    required this.color,
  });
}

class LessonPlayerScreen extends StatefulWidget {
  final List<LessonItem> lessons;
  final int initialIndex;
  final bool useHindi;

  const LessonPlayerScreen({
    super.key,
    required this.lessons,
    required this.initialIndex,
    required this.useHindi,
  });

  @override
  State<LessonPlayerScreen> createState() => _LessonPlayerScreenState();
}

class _LessonPlayerScreenState extends State<LessonPlayerScreen> {
  late int _currentIndex;
  int? _activeTileIndex;
  bool _isPlaying = false;
  bool _isRepeat = false;
  Timer? _autoPlayTimer;

  static const List<LessonTileData> _takhtiTiles = <LessonTileData>[
    LessonTileData(arabic: 'ط', labelHindi: 'तो', labelEnglish: 'To', color: Colors.black),
    LessonTileData(arabic: 'ظ', labelHindi: 'ज़ो', labelEnglish: 'Zo', color: Colors.orange),
    LessonTileData(arabic: 'ع', labelHindi: 'ऐन', labelEnglish: 'Ain', color: Colors.blue),
    LessonTileData(arabic: 'غ', labelHindi: 'ग़ैन', labelEnglish: 'Ghain', color: Colors.pink),
    LessonTileData(arabic: 'ف', labelHindi: 'फ़ा', labelEnglish: 'Fa', color: Colors.pinkAccent),
    LessonTileData(arabic: 'ق', labelHindi: 'क़ाफ़', labelEnglish: 'Qaf', color: Colors.red),
    LessonTileData(arabic: 'ك', labelHindi: 'काफ़', labelEnglish: 'Kaf', color: Colors.green),
    LessonTileData(arabic: 'ل', labelHindi: 'लाम', labelEnglish: 'Lam', color: Colors.brown),
    LessonTileData(arabic: 'م', labelHindi: 'मीम', labelEnglish: 'Meem', color: Colors.lightBlue),
    LessonTileData(arabic: 'ن', labelHindi: 'नून', labelEnglish: 'Noon', color: Colors.redAccent),
    LessonTileData(arabic: 'و', labelHindi: 'वाव', labelEnglish: 'Waw', color: Colors.indigo),
    LessonTileData(arabic: 'ه', labelHindi: 'हा', labelEnglish: 'Ha', color: Colors.deepOrange),
    LessonTileData(arabic: 'ء', labelHindi: 'हमज़ा', labelEnglish: 'Hamza', color: Colors.red),
    LessonTileData(arabic: 'ي', labelHindi: 'या', labelEnglish: 'Ya', color: Colors.green),
    LessonTileData(arabic: 'ى', labelHindi: 'या', labelEnglish: 'Ya', color: Colors.purple),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  @override
  void dispose() {
    _stopAutoPlay();
    super.dispose();
  }

  LessonItem get _currentItem => widget.lessons[_currentIndex];

  void _highlightTile(int tileIndex, {required bool showToast}) {
    final LessonTileData tile = _takhtiTiles[tileIndex];
    setState(() => _activeTileIndex = tileIndex);

    if (!showToast) return;
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 650),
        content: Text(
          widget.useHindi
              ? '${tile.arabic}  —  ${tile.labelHindi}'
              : '${tile.arabic}  —  ${tile.labelEnglish}',
        ),
      ),
    );
  }

  void _startAutoPlay() {
    _stopAutoPlay();
    setState(() => _isPlaying = true);

    int step = _activeTileIndex ?? 0;
    if (step >= _takhtiTiles.length) step = 0;
    _highlightTile(step, showToast: false);

    _autoPlayTimer = Timer.periodic(const Duration(milliseconds: 1100), (_) {
      if (!mounted) return;
      step++;
      if (step < _takhtiTiles.length) {
        _highlightTile(step, showToast: false);
      } else if (_isRepeat) {
        step = 0;
        _highlightTile(step, showToast: false);
      } else if (_currentIndex < widget.lessons.length - 1) {
        _goTo(_currentIndex + 1, keepPlaying: true);
        step = -1;
      } else {
        _stopAutoPlay();
      }
    });
  }

  void _stopAutoPlay() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = null;
    if (mounted && _isPlaying) {
      setState(() => _isPlaying = false);
    }
  }

  void _goTo(int newIndex, {bool keepPlaying = false}) {
    if (newIndex < 0 || newIndex >= widget.lessons.length) return;
    if (!keepPlaying) _stopAutoPlay();
    setState(() {
      _currentIndex = newIndex;
      _activeTileIndex = null;
    });
  }

  void _showInfoDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(widget.useHindi ? 'इस्तेमाल का तरीका' : 'How to Use'),
        content: Text(
          widget.useHindi
              ? '• किसी अक्षर को छूने पर वह हाइलाइट होगा (ऑडियो जुड़ने पर आवाज़ आएगी)।\n• Play से क्रमवार पढ़ना शुरू होगा।\n• Stop से रुक जाएगा।\n• Repeat से पेज दोहराया जाएगा।\n• आगे / पीछे से तख़्ती बदलेगी।'
              : '• Tap a letter to highlight it (audio plays once wired).\n• Play reads sequentially.\n• Stop pauses playback.\n• Repeat loops the page.\n• Next / Prev changes lessons.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LessonItem item = _currentItem;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String? readingText =
        widget.useHindi ? item.hindiReading : item.englishReading;
    final String? ruleNoteText =
        widget.useHindi ? item.ruleNoteHindi : item.ruleNoteEnglish;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6C9),
      appBar: AppBar(
        title: Text(widget.useHindi ? item.titleHindi : item.titleEnglish),
        actions: <Widget>[
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text(
                '${_currentIndex + 1}/${widget.lessons.length}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          if ((readingText != null && readingText.isNotEmpty) ||
              (ruleNoteText != null && ruleNoteText.isNotEmpty))
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(12, 10, 12, 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black12),
              ),
              child: Text(
                [
                  if (readingText != null && readingText.isNotEmpty) readingText,
                  if (ruleNoteText != null && ruleNoteText.isNotEmpty) ruleNoteText,
                ].join(' • '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12.5),
              ),
            ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _takhtiTiles.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.92,
              ),
              itemBuilder: (BuildContext context, int index) {
                final LessonTileData tile = _takhtiTiles[index];
                final bool isSelected = _activeTileIndex == index;

                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _highlightTile(index, showToast: true),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.amber.withValues(alpha: 0.35)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected ? scheme.primary : Colors.black26,
                        width: isSelected ? 2.5 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          widget.useHindi ? tile.labelHindi : tile.labelEnglish,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tile.arabic,
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            color: tile.color,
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
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          color: scheme.secondaryContainer,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              IconButton(
                tooltip: 'Home',
                onPressed: () {
                  _stopAutoPlay();
                  Navigator.of(context).popUntil((Route<dynamic> r) => r.isFirst);
                },
                icon: const Icon(Icons.home),
              ),
              IconButton(
                tooltip: 'Play',
                onPressed: _startAutoPlay,
                icon: Icon(
                  Icons.play_arrow,
                  color: _isPlaying ? Colors.green.shade800 : null,
                ),
              ),
              IconButton(
                tooltip: 'Stop',
                onPressed: _stopAutoPlay,
                icon: const Icon(Icons.stop, color: Colors.red),
              ),
              IconButton(
                tooltip: 'Repeat',
                onPressed: () => setState(() => _isRepeat = !_isRepeat),
                icon: Icon(
                  Icons.repeat,
                  color: _isRepeat ? scheme.primary : null,
                ),
              ),
              TextButton(
                onPressed: _currentIndex < widget.lessons.length - 1
                    ? () => _goTo(_currentIndex + 1)
                    : null,
                child: Text(widget.useHindi ? 'आगे' : 'Next'),
              ),
              TextButton(
                onPressed:
                    _currentIndex > 0 ? () => _goTo(_currentIndex - 1) : null,
                child: Text(widget.useHindi ? 'पीछे' : 'Prev'),
              ),
              IconButton(
                tooltip: 'Info',
                onPressed: _showInfoDialog,
                icon: const Icon(Icons.info_outline),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

