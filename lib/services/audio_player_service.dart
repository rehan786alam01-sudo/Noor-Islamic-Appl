import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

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

  final AudioPlayer _audioPlayer = AudioPlayer();
  final FlutterTts _tts = FlutterTts();

  bool _initialized = false;
  bool _isDisposed = false;
  int _playbackSession = 0;

  String _selectedQariId = availableQaris.first.id;
  bool _useTtsFallback = true;
  String? _activeTtsText;
  String? _currentLessonId;
  String? _activeAudioPath;
  bool _isPlaying = false;
  bool _isAutoRepeatEnabled = false;
  int _repeatTargetCount = 3;
  int _completedRepeats = 0;

  AudioPlayerService() {
    unawaited(_initEngines());
  }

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

  Future<void> _initEngines() async {
    if (_initialized || _isDisposed) return;
    _initialized = true;

    _audioPlayer.onPlayerComplete.listen((_) async {
      if (_isDisposed) return;
      await onTrackCompleted();
    });

    try {
      await _tts.awaitSpeakCompletion(true);
      _tts.setCompletionHandler(() async {
        if (_isDisposed) return;
        await onTrackCompleted();
      });
    } catch (_) {}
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
    _safeNotify();
  }

  Future<void> selectQari(String qariId, {bool replayCurrent = true}) async {
    final bool exists = availableQaris.any((QariOption q) => q.id == qariId);
    if (!exists || _selectedQariId == qariId) return;

    _selectedQariId = qariId;
    _completedRepeats = 0;

    if (_currentLessonId != null) {
      _activeAudioPath = resolveAssetPath(_currentLessonId!);
      if (replayCurrent) {
        final int session = ++_playbackSession;
        await _startPlayback(
          session: session,
          assetPath: _activeAudioPath!,
          ttsText: _activeTtsText,
        );
      }
    }
    _safeNotify();
  }

  Future<void> playLessonAudio({
    required String lessonId,
    String? ttsText,
    bool resetRepeatCounter = true,
  }) async {
    await _initEngines();
    if (_isDisposed) return;

    final int session = ++_playbackSession;
    _currentLessonId = lessonId;
    _activeAudioPath = resolveAssetPath(lessonId);
    _activeTtsText = _useTtsFallback ? ttsText?.trim() : null;

    if (resetRepeatCounter) {
      _completedRepeats = 0;
    }

    await _startPlayback(
      session: session,
      assetPath: _activeAudioPath!,
      ttsText: _activeTtsText,
    );
    _safeNotify();
  }

  Future<void> _startPlayback({
    required int session,
    required String assetPath,
    required String? ttsText,
  }) async {
    if (_isDisposed || session != _playbackSession) return;

    _isPlaying = true;

    try {
      await _tts.stop();
      await _audioPlayer.stop();
      if (_isDisposed || session != _playbackSession) return;

      await _audioPlayer.play(AssetSource(assetPath));
      return;
    } catch (_) {
      // लोकल ऑडियो न हो तो चुपचाप TTS पर जाएँ
    }

    if (_isDisposed || session != _playbackSession) return;

    final String cleanText = (ttsText ?? '').trim();
    if (_useTtsFallback && cleanText.isNotEmpty) {
      try {
        final bool isArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(cleanText);
        await _tts.setLanguage(isArabic ? 'ar-SA' : 'hi-IN');
        if (_isDisposed || session != _playbackSession) return;

        await _tts.speak(cleanText);
        return;
      } catch (_) {}
    }

    if (session == _playbackSession) {
      _isPlaying = false;
    }
  }

  Future<void> pause() async {
    if (!_isPlaying) return;
    _playbackSession++;
    _isPlaying = false;

    try {
      await _audioPlayer.pause();
    } catch (_) {}
    try {
      await _tts.stop();
    } catch (_) {}
    _safeNotify();
  }

  Future<void> stop() async {
    _playbackSession++;
    _isPlaying = false;
    _activeTtsText = null;
    _completedRepeats = 0;

    try {
      await _audioPlayer.stop();
    } catch (_) {}
    try {
      await _tts.stop();
    } catch (_) {}
    _safeNotify();
  }

  void toggleAutoRepeat({int? targetCount}) {
    if (targetCount != null && targetCount > 0) {
      _repeatTargetCount = targetCount;
    }
    _isAutoRepeatEnabled = !_isAutoRepeatEnabled;
    _completedRepeats = 0;
    _safeNotify();
  }

  void setRepeatTargetCount(int count) {
    if (count < 1) return;
    _repeatTargetCount = count;
    _completedRepeats = 0;
    _safeNotify();
  }

  Future<void> onTrackCompleted() async {
    final String? lessonId = _currentLessonId;
    if (lessonId == null || _isDisposed) {
      await stop();
      return;
    }

    if (_isAutoRepeatEnabled) {
      _completedRepeats += 1;
      if (_completedRepeats < _repeatTargetCount) {
        final int session = ++_playbackSession;
        _activeAudioPath = resolveAssetPath(lessonId);
        await _startPlayback(
          session: session,
          assetPath: _activeAudioPath!,
          ttsText: _activeTtsText,
        );
        _safeNotify();
        return;
      }
    }

    _completedRepeats = 0;
    _isPlaying = false;
    _activeTtsText = null;
    _safeNotify();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _playbackSession++;
    unawaited(_audioPlayer.dispose());
    unawaited(_tts.stop());
    super.dispose();
  }
}
