import 'package:flutter_tts/flutter_tts.dart';

class VoiceService {
  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    await _tts.setLanguage('hi-IN');
    await _tts.setSpeechRate(0.42);
    await _tts.setPitch(1.15);
    await _tts.setVolume(1.0);
    await _tts.awaitSpeakCompletion(true);
    _initialized = true;
  }

  Future<void> speak(String text, {required bool isHindi}) async {
    await init();
    await _tts.stop();
    await _tts.setLanguage(isHindi ? 'hi-IN' : 'en-IN');
    await _tts.setSpeechRate(isHindi ? 0.42 : 0.45);
    await _tts.setPitch(1.15);
    await _tts.speak(text);
  }

  Future<void> speakPraise(String text, {required bool isHindi}) async {
    await init();
    await _tts.stop();
    await _tts.setLanguage(isHindi ? 'hi-IN' : 'en-IN');
    await _tts.setSpeechRate(0.46);
    await _tts.setPitch(1.24);
    await _tts.speak(text);
  }

  Future<void> dispose() async {
    await _tts.stop();
  }
}

