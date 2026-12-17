import 'package:flutter/foundation.dart';
import '../models/lesson_item.dart';

class AudioPlayerService extends ChangeNotifier {
  LessonItem? _currentItem;
  bool _isPlaying = false;
  bool _isAutoRepeatEnabled = false;
  int _repeatTargetCount = 3;
  int _completedRepeats = 0;

  LessonItem? get currentItem => _currentItem;
  bool get isPlaying => _isPlaying;
  bool get isAutoRepeatEnabled => _isAutoRepeatEnabled;
  int get repeatTargetCount => _repeatTargetCount;
  int get completedRepeats => _completedRepeats;

  Future<void> playItem(LessonItem item, {bool resetRepeatCounter = true}) async {
    _currentItem = item;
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

  Future<void> onTrackCompleted() async {
    final item = _currentItem;
    if (item == null) {
      _isPlaying = false;
      notifyListeners();
      return;
    }

    if (_isAutoRepeatEnabled) {
      _completedRepeats += 1;
      if (_completedRepeats < _repeatTargetCount) {
        _isPlaying = true;
        notifyListeners();
        return;
      }
    }

    _completedRepeats = 0;
    _isPlaying = false;
    notifyListeners();
  }
}
