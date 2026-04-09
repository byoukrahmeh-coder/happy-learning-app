enum LearningMode {
  letters,
  numbers,
  shapes,
  colors,
  animals,
  emotions,
}

class LearningItem {
  const LearningItem({
    required this.id,
    required this.englishLabel,
    required this.arabicLabel,
    required this.englishVoice,
    required this.arabicVoice,
    required this.emoji,
  });

  final String id;
  final String englishLabel;
  final String arabicLabel;
  final String englishVoice;
  final String arabicVoice;
  final String emoji;

  String label(bool isArabic) => isArabic ? arabicLabel : englishLabel;

  String voice(bool isArabic) => isArabic ? arabicVoice : englishVoice;
}

class GameQuestion {
  const GameQuestion({
    required this.prompt,
    required this.voiceLine,
    required this.correctItem,
    required this.options,
  });

  final String prompt;
  final String voiceLine;
  final LearningItem correctItem;
  final List<LearningItem> options;
}

class ModeInfo {
  const ModeInfo({
    required this.mode,
    required this.emoji,
    required this.englishTitle,
    required this.arabicTitle,
    required this.englishSubtitle,
    required this.arabicSubtitle,
  });

  final LearningMode mode;
  final String emoji;
  final String englishTitle;
  final String arabicTitle;
  final String englishSubtitle;
  final String arabicSubtitle;

  String title(bool isArabic) => isArabic ? arabicTitle : englishTitle;

  String subtitle(bool isArabic) => isArabic ? arabicSubtitle : englishSubtitle;
}
