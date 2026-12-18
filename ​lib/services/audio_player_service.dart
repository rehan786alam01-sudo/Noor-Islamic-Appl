import 'package:flutter/foundation.dart';

class LessonItem {
  final String id;
  final String arabicText;
  final String transliterationHindi;
  final String transliterationEnglish;
  final String translationHindi;
  final String translationEnglish;

  const LessonItem({
    required this.id,
    this.arabicText = '',
    this.transliterationHindi = '',
    this.transliterationEnglish = '',
    this.translationHindi = '',
    this.translationEnglish = '',
  });
}

class QariOption {
  final String id;
  final String nameHindi;
  final String nameEnglish;
  final String folderName;

  const QariOption({
    required this.id,
    required this.nameHindi,
    required this.nameEnglish,
    required this.folderName,
  });
}

class AudioPlayerService extends ChangeNotifier {
  static const List<QariOption> availableQaris = <QariOption>[
    QariOption(
      id: 'qari_1',
      nameHindi: 'क़ारी 1 (मुख्य पाठ)',
      nameEnglish: 'Qari 1 (Main Reciter)',
      folderName: 'qari_1',
    ),
    QariOption(
      id: 'qari_2',
      nameHindi: 'क़ारी 2 (वैकल्पिक पाठ)',
      nameEnglish: 'Qari 2 (Alternate Reciter)',
      folderName: 'qari_2',
    ),
  ];

  String _selectedQariId = availableQaris.first.id;
  bool _useTtsFallback = true;
  String? _activeTtsText;
  LessonItem? _currentItem;
  String? _activeAudioPath;
  bool _isPlaying = false;
  bool _isAutoRepeatEnabled = false;
  int _repeatTargetCount = 3;
  int _completedRepeats = 0;

  List<QariOption> get qaris => availableQaris;
  String get selectedQariId => _selectedQariId;
  bool get useTtsFallback => _useTtsFallback;
  String? get activeTtsText => _activeTtsText;

  QariOption get selectedQari {
    return availableQaris.firstWhere(
      (QariOption q) => q.id == _selectedQariId,
      orElse: () => availableQaris.first,
    );
  }

  LessonItem? get currentItem => _currentItem;
  String? get activeAudioPath => _activeAudioPath;
  bool get isPlaying => _isPlaying;
  bool get isAutoRepeatEnabled => _isAutoRepeatEnabled;
  int get repeatTargetCount => _repeatTargetCount;
  int get completedRepeats => _completedRepeats;

  String resolveAudioPathForItem(LessonItem item) {
    final String safeId =
        item.id.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    return 'assets/audio/${selectedQari.folderName}/$safeId.mp3';
  }

  String extractTextForTts(LessonItem item, {bool preferHindi = true}) {
    final String primary = item.arabicText.trim();
    if (primary.isNotEmpty) return primary;

    final String transliteration = preferHindi
        ? item.transliterationHindi.trim()
        : item.transliterationEnglish.trim();
    if (transliteration.isNotEmpty) return transliteration;

    return preferHindi
        ? item.translationHindi.trim()
        : item.translationEnglish.trim();
  }

  void setUseTtsFallback(bool enabled) {
    _useTtsFallback = enabled;
    if (!_useTtsFallback) {
      _activeTtsText = null;
    } else if (_currentItem != null) {
      _activeTtsText = extractTextForTts(_currentItem!);
    }
    notifyListeners();
  }

  Future<void> selectQari(String qariId, {bool replayCurrent = true}) async {
    final bool exists = availableQaris.any((QariOption q) => q.id == qariId);
    if (!exists) return;

    _selectedQariId = qariId;
    if (_currentItem != null) {
      _activeAudioPath = resolveAudioPathForItem(_currentItem!);
      _completedRepeats = 0;
      if (replayCurrent) {
        _isPlaying = true;
      }
    }
    notifyListeners();
  }

  Future<void> playItem(
    LessonItem item, {
    bool resetRepeatCounter = true,
    bool preferHindi = true,
  }) async {
    _currentItem = item;
    _activeAudioPath = resolveAudioPathForItem(item);
    _activeTtsText =
        _useTtsFallback ? extractTextForTts(item, preferHindi: preferHindi) : null;
    if (resetRepeatCounter) {
      _completedRepeats = 0;
    }
    _isPlaying = true;
    notifyListeners();
  }

  Future<void> pause() async {
    if (!_isPlaying) return;
    _isPlaying = false;
    notifyListeners();
  }

  Future<void> stop() async {
    _isPlaying = false;
    _activeTtsText = null;
    _completedRepeats = 0;
    notifyListeners();
  }

  void toggleAutoRepeat({int? targetCount}) {
    if (targetCount != null && targetCount > 0) {
      _repeatTargetCount = targetCount;
    }
    _isAutoRepeatEnabled = !_isAutoRepeatEnabled;
    _completedRepeats = 0;
    notifyListeners();
  }

  void setRepeatTargetCount(int count) {
    if (count < 1) return;
    _repeatTargetCount = count;
    _completedRepeats = 0;
    notifyListeners();
  }

  Future<void> onTrackCompleted({bool preferHindi = true}) async {
    final LessonItem? item = _currentItem;
    if (item == null) {
      _isPlaying = false;
      _activeTtsText = null;
      notifyListeners();
      return;
    }

    if (_isAutoRepeatEnabled) {
      _completedRepeats += 1;
      if (_completedRepeats < _repeatTargetCount) {
        _activeAudioPath = resolveAudioPathForItem(item);
        _activeTtsText = _useTtsFallback
            ? extractTextForTts(item, preferHindi: preferHindi)
            : null;
        _isPlaying = true;
        notifyListeners();
        return;
      }
    }

    _completedRepeats = 0;
    _isPlaying = false;
    _activeTtsText = null;
    notifyListeners();
  }
}
