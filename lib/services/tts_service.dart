import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum TtsState { playing, stopped, paused, continued }

class TtsService extends ChangeNotifier {
  FlutterTts? _flutterTts;
  TtsState _ttsState = TtsState.stopped;
  String _currentWord = '';
  int _progress = 0;
  int _totalLength = 0;

  TtsState get ttsState => _ttsState;
  String get currentWord => _currentWord;
  bool get isPlaying => _ttsState == TtsState.playing;
  double get progressPercent => _totalLength > 0 ? _progress / _totalLength : 0.0;

  TtsService() {
    _init();
  }

  Future<void> _init() async {
    _flutterTts = FlutterTts();

    await _flutterTts!.setLanguage('en-IN');
    await _flutterTts!.setSpeechRate(0.45);
    await _flutterTts!.setVolume(1.0);
    await _flutterTts!.setPitch(1.2);

    _flutterTts!.setStartHandler(() {
      _ttsState = TtsState.playing;
      notifyListeners();
    });

    _flutterTts!.setCompletionHandler(() {
      _ttsState = TtsState.stopped;
      _currentWord = '';
      _progress = 0;
      notifyListeners();
    });

    _flutterTts!.setErrorHandler((msg) {
      _ttsState = TtsState.stopped;
      notifyListeners();
    });

    _flutterTts!.setProgressHandler((text, start, end, word) {
      _currentWord = word;
      _progress = end;
      _totalLength = text.length;
      notifyListeners();
    });

    _flutterTts!.setCancelHandler(() {
      _ttsState = TtsState.stopped;
      _currentWord = '';
      _progress = 0;
      notifyListeners();
    });
  }

  Future<void> speak(String text) async {
    if (_flutterTts == null) return;
    if (_ttsState == TtsState.playing) {
      await stop();
      return;
    }
    _totalLength = text.length;
    await _flutterTts!.speak(text);
  }

  Future<void> stop() async {
    await _flutterTts?.stop();
    _ttsState = TtsState.stopped;
    _currentWord = '';
    _progress = 0;
    notifyListeners();
  }

  Future<void> pause() async {
    await _flutterTts?.pause();
    _ttsState = TtsState.paused;
    notifyListeners();
  }

  @override
  void dispose() {
    _flutterTts?.stop();
    super.dispose();
  }
}
