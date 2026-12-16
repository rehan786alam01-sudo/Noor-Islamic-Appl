import 'package:flutter_tts/flutter_tts.dart';

class VoiceService {
  final FlutterTts _tts = FlutterTts();
  bool _isInitialized = false;
  bool isMuted = false;

  Future<void> init() async {
    if (_isInitialized) return;
    await _tts.setSpeechRate(0.45); // छोटे बच्चों के लिए साफ़ और धीमी गति
    await _tts.setPitch(1.15); // हल्की प्यारी आवाज़
    await _tts.setVolume(1.0);
    await _tts.awaitSpeakCompletion(true);
    _isInitialized = true;
  }

  Future<void> setLanguage({required bool isHindi}) async {
    await init();
    final String targetLang = isHindi ? 'hi-IN' : 'en-IN';
    final dynamic available = await _tts.isLanguageAvailable(targetLang);
    if (available == true) {
      await _tts.setLanguage(targetLang);
    } else if (!isHindi) {
      await _tts.setLanguage('en-US');
    }
  }

  Future<void> speak(String text, {required bool isHindi, double pitch = 1.15}) async {
    if (isMuted || text.trim().isEmpty) return;
    await setLanguage(isHindi: isHindi);
    await _tts.setPitch(pitch);
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> speakPraise(String praiseText, {required bool isHindi}) async {
    await speak(praiseText, isHindi: isHindi, pitch: 1.25);
  }

  Future<void> stop() async {
    await _tts.stop();
  }

  Future<void> dispose() async {
    await _tts.stop();
  }
}
