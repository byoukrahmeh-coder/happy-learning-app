import 'dart:math';

import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../models/app_language.dart';
import '../models/game_models.dart';
import 'app_localizations.dart';
import 'audio_service.dart';
import 'game_content_service.dart';
import 'purchase_service.dart';
import 'storage_service.dart';

class AppState extends ChangeNotifier {
  AppState({
    required StorageService storageService,
    required AudioService audioService,
    required PurchaseService purchaseService,
    required GameContentService gameContentService,
  })  : _storageService = storageService,
        _audioService = audioService,
        _purchaseService = purchaseService,
        _gameContentService = gameContentService;

  final StorageService _storageService;
  final AudioService _audioService;
  final PurchaseService _purchaseService;
  final GameContentService _gameContentService;
  final Random _random = Random();

  AppLanguage _language = AppLanguage.english;
  bool _ready = false;
  bool _soundEnabled = true;
  bool _musicEnabled = true;
  Map<int, int> _starsByLevel = {};
  LearningMode? _selectedMode;
  int _currentLevel = 1;
  int _questionNumber = 1;
  int _correctAnswers = 0;
  GameQuestion? _currentQuestion;
  String? _feedbackMessage;
  bool _levelCompleted = false;
  bool _isPurchasing = false;

  bool get isReady => _ready;
  AppLanguage get language => _language;
  bool get isArabic => _language.isArabic;
  bool get soundEnabled => _soundEnabled;
  bool get musicEnabled => _musicEnabled;
  Map<int, int> get starsByLevel => _starsByLevel;
  LearningMode? get selectedMode => _selectedMode;
  int get currentLevel => _currentLevel;
  int get questionNumber => _questionNumber;
  int get correctAnswers => _correctAnswers;
  GameQuestion? get currentQuestion => _currentQuestion;
  String? get feedbackMessage => _feedbackMessage;
  bool get levelCompleted => _levelCompleted;
  bool get premiumUnlocked => _purchaseService.premiumUnlocked;
  bool get storeAvailable => _purchaseService.storeAvailable;
  bool get purchasePending => _purchaseService.purchasePending || _isPurchasing;
  List<ModeInfo> get modes => _gameContentService.getModes();
  AppLocalizations get t => AppLocalizations(_language);
  ProductDetails? get productDetails => _purchaseService.productDetails;

  Future<void> initialize() async {
    final storedLanguage = await _storageService.loadLanguageCode();
    _language =
        storedLanguage == 'ar' ? AppLanguage.arabic : AppLanguage.english;
    _soundEnabled = await _storageService.loadSoundEnabled();
    _musicEnabled = await _storageService.loadMusicEnabled();
    _starsByLevel = await _storageService.loadStars();

    _purchaseService.onChanged = notifyListeners;
    await _audioService.initialize(_language);
    await _audioService.setSoundEnabled(_soundEnabled);
    await _audioService.setMusicEnabled(_musicEnabled);
    await _purchaseService.initialize();

    _ready = true;
    notifyListeners();
  }

  bool isLevelLocked(int level) => level > 5 && !premiumUnlocked;

  int get totalStars =>
      _starsByLevel.values.fold(0, (sum, value) => sum + value);

  String productPrice() => productDetails?.price ?? '\$4.99';

  String productTitle() => productDetails?.title ?? t.premiumTitle;

  String productDescription() =>
      productDetails?.description ?? t.premiumDescription;

  int starsForLevel(int level) => _starsByLevel[level] ?? 0;

  Future<void> toggleLanguage() async {
    _language =
        _language == AppLanguage.english ? AppLanguage.arabic : AppLanguage.english;
    await _storageService.saveLanguageCode(_language.code);
    await _audioService.setLanguage(_language);

    if (_selectedMode != null && !_levelCompleted) {
      _currentQuestion = _buildQuestion();
    }

    notifyListeners();
  }

  Future<void> setSoundEnabled(bool value) async {
    _soundEnabled = value;
    await _storageService.saveSoundEnabled(value);
    await _audioService.setSoundEnabled(value);
    notifyListeners();
  }

  Future<void> setMusicEnabled(bool value) async {
    _musicEnabled = value;
    await _storageService.saveMusicEnabled(value);
    await _audioService.setMusicEnabled(value);
    notifyListeners();
  }

  void selectMode(LearningMode mode) {
    _selectedMode = mode;
    notifyListeners();
  }

  Future<void> startLevel(int level) async {
    _currentLevel = level;
    _questionNumber = 1;
    _correctAnswers = 0;
    _feedbackMessage = null;
    _levelCompleted = false;
    _currentQuestion = _buildQuestion();
    notifyListeners();
    await speakCurrentQuestion();
  }

  Future<void> replayLevel() async {
    await startLevel(_currentLevel);
  }

  GameQuestion _buildQuestion() {
    return _gameContentService.generateQuestion(
      mode: _selectedMode!,
      level: _currentLevel,
      localization: t,
    );
  }

  Future<void> speakCurrentQuestion() async {
    final line = _currentQuestion?.voiceLine;
    if (line != null) {
      await _audioService.speak(line);
    }
  }

  int currentStarReward() {
    if (!_levelCompleted) {
      return 0;
    }
    if (_correctAnswers >= 5) {
      return 3;
    }
    if (_correctAnswers == 4) {
      return 2;
    }
    if (_correctAnswers == 3) {
      return 1;
    }
    return 0;
  }

  Future<bool> answerQuestion(LearningItem selectedItem) async {
    final question = _currentQuestion;
    if (question == null) {
      return false;
    }

    final isCorrect = selectedItem.id == question.correctItem.id;
    _feedbackMessage = isCorrect ? t.greatJob : t.tryAgain;
    notifyListeners();

    if (isCorrect) {
      _correctAnswers++;
      await _audioService.playCorrect();

      if (_questionNumber >= 5) {
        _levelCompleted = true;
        final stars = currentStarReward();
        final best = max(_starsByLevel[_currentLevel] ?? 0, stars);
        // Save the best score per level so progress survives app restarts.
        _starsByLevel[_currentLevel] = best;
        await _storageService.saveStars(_currentLevel, best);
        notifyListeners();
        return true;
      }

      await Future<void>.delayed(const Duration(milliseconds: 700));
      _questionNumber++;
      _currentQuestion = _buildQuestion();
      notifyListeners();
      await speakCurrentQuestion();
      return false;
    }

    await _audioService.playWrong();
    final questionOptions = List<LearningItem>.from(question.options)..shuffle(_random);
    _currentQuestion = GameQuestion(
      prompt: question.prompt,
      voiceLine: question.voiceLine,
      correctItem: question.correctItem,
      options: questionOptions,
    );
    notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 250));
    await speakCurrentQuestion();
    return false;
  }

  Future<bool> buyPremium() async {
    if (!_purchaseService.storeAvailable) {
      return false;
    }
    _isPurchasing = true;
    notifyListeners();
    final result = await _purchaseService.buyPremium();
    _isPurchasing = false;
    notifyListeners();
    return result;
  }

  Future<void> restorePurchases() async {
    _isPurchasing = true;
    notifyListeners();
    await _purchaseService.restorePurchases();
    _isPurchasing = false;
    notifyListeners();
  }

  Future<void> disposeServices() async {
    await _audioService.dispose();
    await _purchaseService.dispose();
  }
}
