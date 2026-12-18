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
  late final PageController _pageController;
  late int _currentIndex;
  int? _activeTileIndex;
  final Set<int> _revealedTiles = <int>{};

  bool _isPlaying = false;
  bool _isRepeat = false;
  bool _isHifzMode = false;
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
    final int maxIndex = widget.lessons.isEmpty ? 0 : widget.lessons.length - 1;
    _currentIndex = widget.initialIndex.clamp(0, maxIndex);
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _stopAutoPlay();
    _pageController.dispose();
    super.dispose();
  }

  void _onTileTap(int tileIndex) {
    if (tileIndex < 0 || tileIndex >= _takhtiTiles.length) return;
    final LessonTileData tile = _takhtiTiles[tileIndex];

    setState(() {
      _activeTileIndex = tileIndex;
      if (_isHifzMode) {
        _revealedTiles.add(tileIndex);
      }
    });

    if (!mounted) return;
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
    if (widget.lessons.isEmpty || _takhtiTiles.isEmpty) return;

    int step = _activeTileIndex ?? 0;
    if (step < 0 || step >= _takhtiTiles.length) step = 0;

    setState(() {
      _isPlaying = true;
      _activeTileIndex = step;
    });

    _autoPlayTimer = Timer.periodic(const Duration(milliseconds: 1100), (_) {
      if (!mounted) return;

      if (step + 1 < _takhtiTiles.length) {
        step++;
        setState(() => _activeTileIndex = step);
      } else if (_isRepeat) {
        step = 0;
        setState(() {
          _activeTileIndex = step;
          _revealedTiles.clear();
        });
      } else if (_currentIndex < widget.lessons.length - 1) {
        step = 0;
        _goToPage(_currentIndex + 1, keepPlaying: true);
        setState(() => _activeTileIndex = step);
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

  void _toggleHifzMode() {
    setState(() {
      _isHifzMode = !_isHifzMode;
      _revealedTiles.clear();
    });
  }

  void _goToPage(int newIndex, {bool keepPlaying = false}) {
    if (newIndex < 0 || newIndex >= widget.lessons.length) return;
    if (!keepPlaying) _stopAutoPlay();

    setState(() {
      _currentIndex = newIndex;
      _activeTileIndex = keepPlaying ? 0 : null;
      _revealedTiles.clear();
    });

    if (_pageController.hasClients && _pageController.page?.round() != newIndex) {
      _pageController.animateToPage(
        newIndex,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
      );
    }
  }

  void _showInfoDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(widget.useHindi ? 'इस्तेमाल का तरीका' : 'How to Use'),
        content: Text(
          widget.useHindi
              ? '• पन्ने दाएँ-बाएँ घसकाकर पेज बदलें।\n• अक्षर छूने पर हाइलाइट व नाम दिखेगा।\n• हिफ़्ज़ बटन से अक्षर छुपाकर याद करें (छूने पर खुलेगा)।\n• Play से चेन में पढ़ना शुरू होगा, Stop से रुकेगा, Repeat से दोहराएगा।'
              : '• Swipe left/right to change pages.\n• Tap a tile to highlight and preview.\n• Hifz mode hides letters until tapped.\n• Play starts chain playback, Stop pauses, Repeat loops.',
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
    if (widget.lessons.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.useHindi ? 'लेसन' : 'Lesson')),
        body: Center(
          child: Text(
            widget.useHindi ? 'कोई लेसन उपलब्ध नहीं है।' : 'No lessons available.',
          ),
        ),
      );
    }

    final LessonItem currentItem = widget.lessons[_currentIndex];
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6C9),
      appBar: AppBar(
        title: Text(
          widget.useHindi ? currentItem.titleHindi : currentItem.titleEnglish,
        ),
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
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.lessons.length,
        onPageChanged: (int page) {
          _stopAutoPlay();
          setState(() {
            _currentIndex = page;
            _activeTileIndex = null;
            _revealedTiles.clear();
          });
        },
        itemBuilder: (BuildContext context, int pageIndex) {
          return GridView.builder(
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
              final bool isSelected =
                  pageIndex == _currentIndex && _activeTileIndex == index;
              final bool hideLetter =
                  _isHifzMode && !_revealedTiles.contains(index) && !isSelected;

              return InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => _onTileTap(index),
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
                        hideLetter
                            ? (widget.useHindi ? 'हिफ़्ज़' : 'Hifz')
                            : (widget.useHindi
                                ? tile.labelHindi
                                : tile.labelEnglish),
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        hideLetter ? '؟' : tile.arabic,
                        style: TextStyle(
                          fontSize: hideLetter ? 34 : 42,
                          fontWeight: FontWeight.bold,
                          color: hideLetter ? Colors.grey : tile.color,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          color: scheme.secondaryContainer,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                IconButton(
                  tooltip: 'Home',
                  onPressed: () {
                    _stopAutoPlay();
                    Navigator.of(context)
                        .popUntil((Route<dynamic> r) => r.isFirst);
                  },
                  icon: const Icon(Icons.home),
                ),
                TextButton.icon(
                  onPressed: _toggleHifzMode,
                  icon: Icon(
                    _isHifzMode ? Icons.visibility_off : Icons.menu_book,
                    size: 18,
                  ),
                  label: Text(
                    _isHifzMode
                        ? (widget.useHindi ? 'हिफ़्ज़' : 'Hifz')
                        : (widget.useHindi ? 'नॉर्मल' : 'Normal'),
                  ),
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
                  onPressed: _currentIndex > 0
                      ? () => _goToPage(_currentIndex - 1)
                      : null,
                  child: Text(widget.useHindi ? 'पीछे' : 'Prev'),
                ),
                TextButton(
                  onPressed: _currentIndex < widget.lessons.length - 1
                      ? () => _goToPage(_currentIndex + 1)
                      : null,
                  child: Text(widget.useHindi ? 'आगे' : 'Next'),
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
      ),
    );
  }
}
