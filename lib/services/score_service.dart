import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScoreService extends ChangeNotifier {
  int _stars = 0;
  int _totalAnswered = 0;
  int _correctAnswers = 0;

  int get stars => _stars;
  int get totalAnswered => _totalAnswered;
  int get correctAnswers => _correctAnswers;

  ScoreService() {
    _loadScore();
  }

  Future<void> _loadScore() async {
    final prefs = await SharedPreferences.getInstance();
    _stars = prefs.getInt('stars') ?? 0;
    _totalAnswered = prefs.getInt('totalAnswered') ?? 0;
    _correctAnswers = prefs.getInt('correctAnswers') ?? 0;
    notifyListeners();
  }

  Future<void> addCorrect() async {
    _stars += 3;
    _totalAnswered++;
    _correctAnswers++;
    await _save();
    notifyListeners();
  }

  Future<void> addIncorrect() async {
    _stars += 1;
    _totalAnswered++;
    await _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('stars', _stars);
    await prefs.setInt('totalAnswered', _totalAnswered);
    await prefs.setInt('correctAnswers', _correctAnswers);
  }

  Future<void> reset() async {
    _stars = 0;
    _totalAnswered = 0;
    _correctAnswers = 0;
    await _save();
    notifyListeners();
  }
}
