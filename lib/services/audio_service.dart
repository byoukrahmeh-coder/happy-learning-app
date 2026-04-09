import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../models/app_language.dart';

class AudioService {
  AudioService();

  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _sfxPlayer = AudioPlayer();
  final AudioPlayer _musicPlayer = AudioPlayer();

  bool _soundEnabled = true;
  bool _musicEnabled = true;

  Future<void> initialize(AppLanguage language) async {
    await _tts.awaitSpeakCompletion(true);
    await _tts.setSpeechRate(0.4);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    await setLanguage(language);
  }

  Future<void> setLanguage(AppLanguage language) async {
    await _tts.setLanguage(language.ttsCode);
  }

  Future<void> setSoundEnabled(bool value) async {
    _soundEnabled = value;
    if (!value) {
      await _tts.stop();
    }
  }

  Future<void> setMusicEnabled(bool value) async {
    _musicEnabled = value;
    if (!value) {
      await _musicPlayer.stop();
    } else {
      await playBackgroundMusic();
    }
  }

  Future<void> speak(String text) async {
    if (!_soundEnabled || text.trim().isEmpty) {
      return;
    }
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (e) {
      debugPrint('TTS error: $e');
    }
  }

  Future<void> playCorrect() => _playEffect('audio/correct.wav');

  Future<void> playWrong() => _playEffect('audio/wrong.wav');

  Future<void> _playEffect(String assetPath) async {
    if (!_soundEnabled) {
      return;
    }
    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.play(AssetSource(assetPath));
    } catch (e) {
      debugPrint('SFX error: $e');
    }
  }

  Future<void> playBackgroundMusic() async {
    if (!_musicEnabled) {
      return;
    }
    try {
      await _musicPlayer.stop();
      await _musicPlayer.setReleaseMode(ReleaseMode.loop);
      await _musicPlayer.setVolume(0.18);
      await _musicPlayer.play(AssetSource('audio/background.wav'));
    } catch (e) {
      debugPrint('Music error: $e');
    }
  }

  Future<void> dispose() async {
    await _tts.stop();
    await _sfxPlayer.dispose();
    await _musicPlayer.dispose();
  }
}
