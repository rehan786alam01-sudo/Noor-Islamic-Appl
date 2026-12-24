import 'package:flutter/foundation.dart';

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
  String? _currentLessonId;
  String? _activeAudioPath;
  bool _isPlaying = false;
  bool _isAutoRepeatEnabled = false;
  int _repeatTargetCount = 3;
  int _completedRepeats = 0;

  List<QariOption> get qaris => availableQaris;
  String get selectedQariId => _selectedQariId;
  bool get useTtsFallback => _useTtsFallback;
  String? get activeTtsText => _activeTtsText;
  String? get currentLessonId => _currentLessonId;
  String? get activeAudioPath => _activeAudioPath;
  bool get isPlaying => _isPlaying;
  bool get isAutoRepeatEnabled => _isAutoRepeatEnabled;
  int get repeatTargetCount => _repeatTargetCount;
  int get completedRepeats => _completedRepeats;

  QariOption get selectedQari {
    return availableQaris.firstWhere(
      (QariOption q) => q.id == _selectedQariId,
      orElse: () => availableQaris.first,
    );
  }

  String resolveAssetPath(String lessonId) {
    final String safeId =
        lessonId.trim().replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    return 'audio/${selectedQari.folderName}/$safeId.mp3';
  }

  void setUseTtsFallback(bool enabled) {
    _useTtsFallback = enabled;
    if (!_useTtsFallback) {
      _activeTtsText = null;
    }
    notifyListeners();
  }

  Future<void> selectQari(String qariId, {bool replayCurrent = true}) async {
    final bool exists = availableQaris.any((QariOption q) => q.id == qariId);
    if (!exists || _selectedQariId == qariId) return;

    _selectedQariId = qariId;
    _completedRepeats = 0;

    if (_currentLessonId != null) {
      _activeAudioPath = resolveAssetPath(_currentLessonId!);
      if (replayCurrent) {
        await _startPlayback(_activeAudioPath!, _activeTtsText);
      }
    }
    notifyListeners();
  }

  Future<void> playLessonAudio({
    required String lessonId,
    String? ttsText,
    bool resetRepeatCounter = true,
  }) async {
    _currentLessonId = lessonId;
    _activeAudioPath = resolveAssetPath(lessonId);
    _activeTtsText = _useTtsFallback ? ttsText?.trim() : null;

    if (resetRepeatCounter) {
      _completedRepeats = 0;
    }

    await _startPlayback(_activeAudioPath!, _activeTtsText);
    notifyListeners();
  }

  Future<void> _startPlayback(String assetPath, String? ttsText) async {
    _isPlaying = true;
    // TODO: यहाँ audioplayers / just_audio से assetPath चलाएँ;
    // अगर asset मौजूद न हो और _useTtsFallback true हो तो flutter_tts से ttsText बोलें।
  }

  Future<void> pause() async {
    if (!_isPlaying) return;
    _isPlaying = false;
    // TODO: player.pause(); tts.stop();
    notifyListeners();
  }

  Future<void> stop() async {
    _isPlaying = false;
    _activeTtsText = null;
    _completedRepeats = 0;
    // TODO: player.stop(); tts.stop();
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

  Future<void> onTrackCompleted() async {
    final String? lessonId = _currentLessonId;
    if (lessonId == null) {
      await stop();
      return;
    }

    if (_isAutoRepeatEnabled) {
      _completedRepeats += 1;
      if (_completedRepeats < _repeatTargetCount) {
        _activeAudioPath = resolveAssetPath(lessonId);
        await _startPlayback(_activeAudioPath!, _activeTtsText);
        notifyListeners();
        return;
      }
    }

    _completedRepeats = 0;
    _isPlaying = false;
    _activeTtsText = null;
    notifyListeners();
  }

  @override
  void dispose() {
    // TODO: player.dispose(); tts.stop();
    super.dispose();
  }
}
