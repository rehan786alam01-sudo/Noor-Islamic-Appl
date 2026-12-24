import 'dart:async';
import 'package:flutter/material.dart';
import '../data/lesson_loader.dart';
import '../models/lesson_item.dart';
import '../registry/lesson_registry.dart';
import '../services/audio_player_service.dart';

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

class _LessonLineEntry {
  final String? arabic;
  final String? primary;
  final String? secondary;

  const _LessonLineEntry({
    this.arabic,
    this.primary,
    this.secondary,
  });

  bool get hasContent =>
      (arabic != null && arabic!.trim().isNotEmpty) ||
      (primary != null && primary!.trim().isNotEmpty) ||
      (secondary != null && secondary!.trim().isNotEmpty);

  String get speakText {
    final String? ar = arabic?.trim();
    if (ar != null && ar.isNotEmpty) return ar;
    final String? pr = primary?.trim();
    if (pr != null && pr.isNotEmpty) return pr;
    return secondary?.trim() ?? '';
  }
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
  final AudioPlayerService _audioService = AudioPlayerService();

  late int _currentIndex;
  int? _activeIndex;
  final Set<int> _revealedIndices = <int>{};
  final Map<String, List<_LessonLineEntry>> _loadedCache =
      <String, List<_LessonLineEntry>>{};

  bool _isPlaying = false;
  bool _isRepeat = false;
  bool _isHifzMode = false;
  int _playbackToken = 0;
  Timer? _autoPlayTimer;

  static const List<String> _containerKeys = <String>[
    'items',
    'rows',
    'lines',
    'verses',
    'sections',
    'blocks',
    'entries',
    'lessons',
    'segments',
    'duas',
    'phrases',
    'groups',
    'letters',
    'kalimas',
    'duaLines',
    'specialRules',
  ];

  static const List<String> _textKeys = <String>[
    'arabic',
    'ar',
    'textAr',
    'uthmani',
    'hindi',
    'hi',
    'labelHindi',
    'titleHindi',
    'english',
    'en',
    'labelEnglish',
    'titleEnglish',
    'transliteration',
    'translation',
    'meaning',
    'urdu',
    'text',
    'label',
    'title',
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
    _audioService.dispose();
    _pageController.dispose();
    super.dispose();
  }

  List<_LessonLineEntry> _getLinesForLesson(LessonItem item) {
    final List<_LessonLineEntry>? cached = _loadedCache[item.id];
    if (cached != null) return cached;

    final dynamic rawData = LessonLoader.loadById(item.id);
    final List<_LessonLineEntry> parsed = <_LessonLineEntry>[];
    _collectEntries(rawData, parsed, depth: 0);

    _loadedCache[item.id] = parsed;
    return parsed;
  }

  void _collectEntries(
    dynamic node,
    List<_LessonLineEntry> out, {
    required int depth,
  }) {
    if (node == null || depth > 6) return;

    if (node is String) {
      final String trimmed = node.trim();
      if (trimmed.isNotEmpty) {
        final bool isArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(trimmed);
        out.add(
          _LessonLineEntry(
            arabic: isArabic ? trimmed : null,
            primary: isArabic ? null : trimmed,
          ),
        );
      }
      return;
    }

    if (node is Map) {
      _addEntryFromMap(node, out);
      for (final String key in _containerKeys) {
        if (node.containsKey(key)) {
          _collectEntries(node[key], out, depth: depth + 1);
        }
      }
      return;
    }

    if (node is Iterable) {
      for (final dynamic child in node) {
        _collectEntries(child, out, depth: depth + 1);
      }
      return;
    }

    try {
      final dynamic dyn = node as dynamic;
      final dynamic mapVal = _tryInvokeMap(dyn);
      if (mapVal is Map) {
        _addEntryFromMap(mapVal, out);
        for (final String key in _containerKeys) {
          if (mapVal.containsKey(key)) {
            _collectEntries(mapVal[key], out, depth: depth + 1);
          }
        }
        return;
      }
    } catch (_) {}

    final Map<dynamic, dynamic> extracted = <dynamic, dynamic>{};
    for (final String key in _textKeys) {
      final dynamic val = _tryReadField(node, key);
      if (val != null) {
        extracted[key] = val;
      }
    }
    if (extracted.isNotEmpty) {
      _addEntryFromMap(extracted, out);
    }

    for (final String key in _containerKeys) {
      final dynamic val = _tryReadField(node, key);
      if (val != null) {
        _collectEntries(val, out, depth: depth + 1);
      }
    }
  }

  void _addEntryFromMap(Map<dynamic, dynamic> map, List<_LessonLineEntry> out) {
    final String? arabic = _pickString(map, const <String>[
      'arabic',
      'ar',
      'textAr',
      'uthmani',
    ]);
    final String? hindi = _pickString(map, const <String>[
      'hindi',
      'hi',
      'labelHindi',
      'titleHindi',
    ]);
    final String? english = _pickString(map, const <String>[
      'english',
      'en',
      'labelEnglish',
      'titleEnglish',
      'transliteration',
    ]);
    final String? translation = _pickString(map, const <String>[
      'translation',
      'meaning',
      'urdu',
      'text',
      'label',
      'title',
    ]);

    final String? primary = widget.useHindi
        ? (hindi ?? translation ?? english)
        : (english ?? translation ?? hindi);
    final String? secondary = widget.useHindi
        ? (english != primary ? english : null)
        : (hindi != primary ? hindi : null);

    final _LessonLineEntry entry = _LessonLineEntry(
      arabic: arabic,
      primary: primary,
      secondary: secondary,
    );
    if (entry.hasContent) {
      out.add(entry);
    }
  }

  dynamic _tryInvokeMap(dynamic obj) {
    try {
      return obj.toMap();
    } catch (_) {}
    try {
      return obj.toJson();
    } catch (_) {}
    return null;
  }

  dynamic _tryReadField(dynamic obj, String name) {
    try {
      switch (name) {
        case 'arabic':
          return obj.arabic;
        case 'ar':
          return obj.ar;
        case 'textAr':
          return obj.textAr;
        case 'uthmani':
          return obj.uthmani;
        case 'hindi':
          return obj.hindi;
        case 'hi':
          return obj.hi;
        case 'labelHindi':
          return obj.labelHindi;
        case 'titleHindi':
          return obj.titleHindi;
        case 'english':
          return obj.english;
        case 'en':
          return obj.en;
        case 'labelEnglish':
          return obj.labelEnglish;
        case 'titleEnglish':
          return obj.titleEnglish;
        case 'transliteration':
          return obj.transliteration;
        case 'translation':
          return obj.translation;
        case 'meaning':
          return obj.meaning;
        case 'urdu':
          return obj.urdu;
        case 'text':
          return obj.text;
        case 'label':
          return obj.label;
        case 'title':
          return obj.title;
        case 'items':
          return obj.items;
        case 'rows':
          return obj.rows;
        case 'lines':
          return obj.lines;
        case 'verses':
          return obj.verses;
        case 'sections':
          return obj.sections;
        case 'blocks':
          return obj.blocks;
        case 'entries':
          return obj.entries;
        case 'lessons':
          return obj.lessons;
        case 'segments':
          return obj.segments;
        case 'duas':
          return obj.duas;
        case 'phrases':
          return obj.phrases;
        case 'groups':
          return obj.groups;
        case 'letters':
          return obj.letters;
        case 'kalimas':
          return obj.kalimas;
        case 'duaLines':
          return obj.duaLines;
        case 'specialRules':
          return obj.specialRules;
        default:
          return null;
      }
    } catch (_) {
      return null;
    }
  }

  String? _pickString(Map<dynamic, dynamic> map, List<String> keys) {
    for (final String key in keys) {
      final dynamic value = map[key];
      if (value is String && value.trim().isNotEmpty) {
        return value.trim();
      }
    }
    return null;
  }

  void _playLineAudio(LessonItem lesson, int index, _LessonLineEntry line) {
    final String text = line.speakText;
    if (text.isEmpty) return;
    unawaited(
      _audioService.playLessonAudio(
        lessonId: '${lesson.id}_$index',
        ttsText: text,
      ),
    );
  }

  void _onEntryTap(
    LessonItem lesson,
    int index,
    _LessonLineEntry line, {
    String? previewText,
  }) {
    setState(() {
      _activeIndex = index;
      if (_isHifzMode) {
        _revealedIndices.add(index);
      }
    });

    _playLineAudio(lesson, index, line);

    if (!mounted || previewText == null || previewText.isEmpty) return;
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 650),
        content: Text(previewText),
      ),
    );
  }

  void _startAutoPlay() {
    _stopAutoPlay();
    if (widget.lessons.isEmpty) return;

    final int token = ++_playbackToken;
    final LessonItem currentLesson = widget.lessons[_currentIndex];
    final List<_LessonLineEntry> lines = _getLinesForLesson(currentLesson);
    if (lines.isEmpty) return;

    int step = _activeIndex ?? 0;
    if (step < 0 || step >= lines.length) step = 0;

    setState(() {
      _isPlaying = true;
      _activeIndex = step;
    });
    _playLineAudio(currentLesson, step, lines[step]);

    _autoPlayTimer = Timer.periodic(const Duration(milliseconds: 1400), (_) {
      if (!mounted || token != _playbackToken) return;

      final LessonItem activeLesson = widget.lessons[_currentIndex];
      final List<_LessonLineEntry> activeLines = _getLinesForLesson(activeLesson);
      if (activeLines.isEmpty) {
        _stopAutoPlay();
        return;
      }

      if (step + 1 < activeLines.length) {
        step++;
        setState(() => _activeIndex = step);
        _playLineAudio(activeLesson, step, activeLines[step]);
      } else if (_isRepeat) {
        step = 0;
        setState(() {
          _activeIndex = step;
          _revealedIndices.clear();
        });
        _playLineAudio(activeLesson, step, activeLines[step]);
      } else if (_currentIndex < widget.lessons.length - 1) {
        step = 0;
        _goToPage(_currentIndex + 1, keepPlaying: true, token: token);
        final LessonItem nextLesson = widget.lessons[_currentIndex];
        final List<_LessonLineEntry> nextLines = _getLinesForLesson(nextLesson);
        setState(() => _activeIndex = step);
        if (nextLines.isNotEmpty) {
          _playLineAudio(nextLesson, step, nextLines[step]);
        }
      } else {
        _stopAutoPlay();
      }
    });
  }

  void _stopAutoPlay() {
    _playbackToken++;
    _autoPlayTimer?.cancel();
    _autoPlayTimer = null;
    unawaited(_audioService.stop());
    if (mounted && _isPlaying) {
      setState(() => _isPlaying = false);
    }
  }

  void _toggleHifzMode() {
    setState(() {
      _isHifzMode = !_isHifzMode;
      _revealedIndices.clear();
    });
  }

  void _goToPage(
    int newIndex, {
    bool keepPlaying = false,
    int? token,
  }) {
    if (newIndex < 0 || newIndex >= widget.lessons.length) return;
    if (!keepPlaying) {
      _stopAutoPlay();
    } else if (token != null && token != _playbackToken) {
      return;
    }

    setState(() {
      _currentIndex = newIndex;
      _activeIndex = keepPlaying ? 0 : null;
      _revealedIndices.clear();
    });

    if (_pageController.hasClients &&
        _pageController.page?.round() != newIndex) {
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
              ? '• पन्ने दाएँ-बाएँ घसकाकर पेज बदलें।\n• किताब की लाइनें क्रम से ऊपर से नीचे दिखेंगी।\n• हिफ़्ज़ बटन से लाइन छुपाकर याद करें (छूने पर खुलेगी)।\n• Play से चेन में पढ़ना शुरू होगा, Stop से रुकेगा, Repeat से दोहराएगा।'
              : '• Swipe left/right to change pages.\n• Book lines appear sequentially from top to bottom.\n• Hifz mode hides lines until tapped.\n• Play starts chain playback, Stop pauses, Repeat loops.',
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
            _activeIndex = null;
            _revealedIndices.clear();
          });
        },
        itemBuilder: (BuildContext context, int pageIndex) {
          final LessonItem lesson = widget.lessons[pageIndex];
          final List<_LessonLineEntry> lines = _getLinesForLesson(lesson);

          if (lines.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  widget.useHindi
                      ? 'इस लेसन का डेटा अभी उपलब्ध नहीं है।'
                      : 'No lesson content available yet.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                  ),
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(14),
            itemCount: lines.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (BuildContext context, int index) {
              final _LessonLineEntry line = lines[index];
              final bool isSelected =
                  pageIndex == _currentIndex && _activeIndex == index;
              final bool hideLine = _isHifzMode &&
                  !_revealedIndices.contains(index) &&
                  !isSelected;

              final String preview = <String>[
                if (line.arabic != null) line.arabic!,
                if (line.primary != null) line.primary!,
              ].join(' — ');

              return InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => _onEntryTap(
                  lesson,
                  index,
                  line,
                  previewText: preview,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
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
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: scheme.primary,
                            ),
                          ),
                          if (hideLine)
                            Text(
                              widget.useHindi
                                  ? 'हिफ़्ज़ (छूकर देखें)'
                                  : 'Hifz (Tap to reveal)',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                        ],
                      ),
                      if (line.arabic != null) ...<Widget>[
                        const SizedBox(height: 6),
                        Text(
                          hideLine ? '••••••' : line.arabic!,
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontSize: hideLine ? 24 : 32,
                            fontWeight: FontWeight.bold,
                            color: hideLine ? Colors.grey : Colors.black87,
                          ),
                        ),
                      ],
                      if (line.primary != null) ...<Widget>[
                        const SizedBox(height: 6),
                        Text(
                          hideLine ? '••••' : line.primary!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: hideLine ? Colors.grey : Colors.black87,
                          ),
                        ),
                      ],
                      if (line.secondary != null && !hideLine) ...<Widget>[
                        const SizedBox(height: 4),
                        Text(
                          line.secondary!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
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
