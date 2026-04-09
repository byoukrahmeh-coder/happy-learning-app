import 'dart:math';

import '../models/game_models.dart';
import 'app_localizations.dart';

class GameContentService {
  final Random _random = Random();

  static const List<ModeInfo> modes = [
    ModeInfo(
      mode: LearningMode.letters,
      emoji: '🔤',
      englishTitle: 'Letters',
      arabicTitle: 'الحروف',
      englishSubtitle: 'A to Z with fun words',
      arabicSubtitle: 'من A إلى Z مع كلمات ممتعة',
    ),
    ModeInfo(
      mode: LearningMode.numbers,
      emoji: '🔢',
      englishTitle: 'Numbers',
      arabicTitle: 'الأرقام',
      englishSubtitle: 'Learn numbers 1 to 10',
      arabicSubtitle: 'تعلّم الأرقام من ١ إلى ١٠',
    ),
    ModeInfo(
      mode: LearningMode.shapes,
      emoji: '🟠',
      englishTitle: 'Shapes',
      arabicTitle: 'الأشكال',
      englishSubtitle: 'Circle, square and more',
      arabicSubtitle: 'دائرة ومربع والمزيد',
    ),
    ModeInfo(
      mode: LearningMode.colors,
      emoji: '🎨',
      englishTitle: 'Colors',
      arabicTitle: 'الألوان',
      englishSubtitle: 'Bright and beautiful colors',
      arabicSubtitle: 'ألوان جميلة ومشرقة',
    ),
    ModeInfo(
      mode: LearningMode.animals,
      emoji: '🦁',
      englishTitle: 'Animals',
      arabicTitle: 'الحيوانات',
      englishSubtitle: 'Friendly animals',
      arabicSubtitle: 'حيوانات لطيفة',
    ),
    ModeInfo(
      mode: LearningMode.emotions,
      emoji: '😊',
      englishTitle: 'Emotions',
      arabicTitle: 'المشاعر',
      englishSubtitle: 'Happy, calm and more',
      arabicSubtitle: 'سعيد وهادئ والمزيد',
    ),
  ];

  final Map<LearningMode, List<LearningItem>> _items = {
    LearningMode.letters: const [
      LearningItem(id: 'A', englishLabel: 'A', arabicLabel: 'أ', englishVoice: 'A for Apple', arabicVoice: 'أ مثل أسد', emoji: '🍎'),
      LearningItem(id: 'B', englishLabel: 'B', arabicLabel: 'ب', englishVoice: 'B for Ball', arabicVoice: 'ب مثل بطة', emoji: '⚽'),
      LearningItem(id: 'C', englishLabel: 'C', arabicLabel: 'C', englishVoice: 'C for Cat', arabicVoice: 'سي مثل قطة', emoji: '🐱'),
      LearningItem(id: 'D', englishLabel: 'D', arabicLabel: 'D', englishVoice: 'D for Dog', arabicVoice: 'دي مثل كلب', emoji: '🐶'),
      LearningItem(id: 'E', englishLabel: 'E', arabicLabel: 'E', englishVoice: 'E for Elephant', arabicVoice: 'إي مثل فيل', emoji: '🐘'),
      LearningItem(id: 'F', englishLabel: 'F', arabicLabel: 'F', englishVoice: 'F for Fish', arabicVoice: 'إف مثل سمكة', emoji: '🐟'),
      LearningItem(id: 'G', englishLabel: 'G', arabicLabel: 'G', englishVoice: 'G for Grapes', arabicVoice: 'جي مثل عنب', emoji: '🍇'),
      LearningItem(id: 'H', englishLabel: 'H', arabicLabel: 'H', englishVoice: 'H for Hat', arabicVoice: 'إتش مثل قبعة', emoji: '🎩'),
      LearningItem(id: 'I', englishLabel: 'I', arabicLabel: 'I', englishVoice: 'I for Ice cream', arabicVoice: 'آي مثل آيس كريم', emoji: '🍦'),
      LearningItem(id: 'J', englishLabel: 'J', arabicLabel: 'J', englishVoice: 'J for Juice', arabicVoice: 'جاي مثل عصير', emoji: '🧃'),
      LearningItem(id: 'K', englishLabel: 'K', arabicLabel: 'K', englishVoice: 'K for Kite', arabicVoice: 'كاي مثل طائرة ورقية', emoji: '🪁'),
      LearningItem(id: 'L', englishLabel: 'L', arabicLabel: 'L', englishVoice: 'L for Lion', arabicVoice: 'إل مثل أسد', emoji: '🦁'),
      LearningItem(id: 'M', englishLabel: 'M', arabicLabel: 'M', englishVoice: 'M for Moon', arabicVoice: 'إم مثل قمر', emoji: '🌙'),
      LearningItem(id: 'N', englishLabel: 'N', arabicLabel: 'N', englishVoice: 'N for Nest', arabicVoice: 'إن مثل عش', emoji: '🪺'),
      LearningItem(id: 'O', englishLabel: 'O', arabicLabel: 'O', englishVoice: 'O for Orange', arabicVoice: 'أو مثل برتقالة', emoji: '🍊'),
      LearningItem(id: 'P', englishLabel: 'P', arabicLabel: 'P', englishVoice: 'P for Panda', arabicVoice: 'بي مثل باندا', emoji: '🐼'),
      LearningItem(id: 'Q', englishLabel: 'Q', arabicLabel: 'Q', englishVoice: 'Q for Queen', arabicVoice: 'كيو مثل ملكة', emoji: '👑'),
      LearningItem(id: 'R', englishLabel: 'R', arabicLabel: 'R', englishVoice: 'R for Rabbit', arabicVoice: 'آر مثل أرنب', emoji: '🐰'),
      LearningItem(id: 'S', englishLabel: 'S', arabicLabel: 'S', englishVoice: 'S for Sun', arabicVoice: 'إس مثل شمس', emoji: '☀️'),
      LearningItem(id: 'T', englishLabel: 'T', arabicLabel: 'T', englishVoice: 'T for Tree', arabicVoice: 'تي مثل شجرة', emoji: '🌳'),
      LearningItem(id: 'U', englishLabel: 'U', arabicLabel: 'U', englishVoice: 'U for Umbrella', arabicVoice: 'يو مثل مظلة', emoji: '☂️'),
      LearningItem(id: 'V', englishLabel: 'V', arabicLabel: 'V', englishVoice: 'V for Violin', arabicVoice: 'في مثل كمان', emoji: '🎻'),
      LearningItem(id: 'W', englishLabel: 'W', arabicLabel: 'W', englishVoice: 'W for Whale', arabicVoice: 'دبليو مثل حوت', emoji: '🐋'),
      LearningItem(id: 'X', englishLabel: 'X', arabicLabel: 'X', englishVoice: 'X for Xylophone', arabicVoice: 'إكس مثل إكسليفون', emoji: '🎼'),
      LearningItem(id: 'Y', englishLabel: 'Y', arabicLabel: 'Y', englishVoice: 'Y for Yo-yo', arabicVoice: 'واي مثل يويو', emoji: '🪀'),
      LearningItem(id: 'Z', englishLabel: 'Z', arabicLabel: 'Z', englishVoice: 'Z for Zebra', arabicVoice: 'زد مثل حمار وحشي', emoji: '🦓'),
    ],
    LearningMode.numbers: const [
      LearningItem(id: '1', englishLabel: '1', arabicLabel: '١', englishVoice: 'One', arabicVoice: 'واحد', emoji: '1️⃣'),
      LearningItem(id: '2', englishLabel: '2', arabicLabel: '٢', englishVoice: 'Two', arabicVoice: 'اثنان', emoji: '2️⃣'),
      LearningItem(id: '3', englishLabel: '3', arabicLabel: '٣', englishVoice: 'Three', arabicVoice: 'ثلاثة', emoji: '3️⃣'),
      LearningItem(id: '4', englishLabel: '4', arabicLabel: '٤', englishVoice: 'Four', arabicVoice: 'أربعة', emoji: '4️⃣'),
      LearningItem(id: '5', englishLabel: '5', arabicLabel: '٥', englishVoice: 'Five', arabicVoice: 'خمسة', emoji: '5️⃣'),
      LearningItem(id: '6', englishLabel: '6', arabicLabel: '٦', englishVoice: 'Six', arabicVoice: 'ستة', emoji: '6️⃣'),
      LearningItem(id: '7', englishLabel: '7', arabicLabel: '٧', englishVoice: 'Seven', arabicVoice: 'سبعة', emoji: '7️⃣'),
      LearningItem(id: '8', englishLabel: '8', arabicLabel: '٨', englishVoice: 'Eight', arabicVoice: 'ثمانية', emoji: '8️⃣'),
      LearningItem(id: '9', englishLabel: '9', arabicLabel: '٩', englishVoice: 'Nine', arabicVoice: 'تسعة', emoji: '9️⃣'),
      LearningItem(id: '10', englishLabel: '10', arabicLabel: '١٠', englishVoice: 'Ten', arabicVoice: 'عشرة', emoji: '🔟'),
    ],
    LearningMode.shapes: const [
      LearningItem(id: 'circle', englishLabel: 'Circle', arabicLabel: 'دائرة', englishVoice: 'Circle', arabicVoice: 'دائرة', emoji: '⚪'),
      LearningItem(id: 'square', englishLabel: 'Square', arabicLabel: 'مربع', englishVoice: 'Square', arabicVoice: 'مربع', emoji: '🟦'),
      LearningItem(id: 'triangle', englishLabel: 'Triangle', arabicLabel: 'مثلث', englishVoice: 'Triangle', arabicVoice: 'مثلث', emoji: '🔺'),
      LearningItem(id: 'rectangle', englishLabel: 'Rectangle', arabicLabel: 'مستطيل', englishVoice: 'Rectangle', arabicVoice: 'مستطيل', emoji: '▭'),
      LearningItem(id: 'star', englishLabel: 'Star', arabicLabel: 'نجمة', englishVoice: 'Star', arabicVoice: 'نجمة', emoji: '⭐'),
      LearningItem(id: 'heart', englishLabel: 'Heart', arabicLabel: 'قلب', englishVoice: 'Heart', arabicVoice: 'قلب', emoji: '❤️'),
    ],
    LearningMode.colors: const [
      LearningItem(id: 'red', englishLabel: 'Red', arabicLabel: 'أحمر', englishVoice: 'Red', arabicVoice: 'أحمر', emoji: '🟥'),
      LearningItem(id: 'blue', englishLabel: 'Blue', arabicLabel: 'أزرق', englishVoice: 'Blue', arabicVoice: 'أزرق', emoji: '🟦'),
      LearningItem(id: 'yellow', englishLabel: 'Yellow', arabicLabel: 'أصفر', englishVoice: 'Yellow', arabicVoice: 'أصفر', emoji: '🟨'),
      LearningItem(id: 'green', englishLabel: 'Green', arabicLabel: 'أخضر', englishVoice: 'Green', arabicVoice: 'أخضر', emoji: '🟩'),
      LearningItem(id: 'orange', englishLabel: 'Orange', arabicLabel: 'برتقالي', englishVoice: 'Orange', arabicVoice: 'برتقالي', emoji: '🟧'),
      LearningItem(id: 'purple', englishLabel: 'Purple', arabicLabel: 'بنفسجي', englishVoice: 'Purple', arabicVoice: 'بنفسجي', emoji: '🟪'),
    ],
    LearningMode.animals: const [
      LearningItem(id: 'lion', englishLabel: 'Lion', arabicLabel: 'أسد', englishVoice: 'Lion', arabicVoice: 'أسد', emoji: '🦁'),
      LearningItem(id: 'cat', englishLabel: 'Cat', arabicLabel: 'قطة', englishVoice: 'Cat', arabicVoice: 'قطة', emoji: '🐱'),
      LearningItem(id: 'dog', englishLabel: 'Dog', arabicLabel: 'كلب', englishVoice: 'Dog', arabicVoice: 'كلب', emoji: '🐶'),
      LearningItem(id: 'elephant', englishLabel: 'Elephant', arabicLabel: 'فيل', englishVoice: 'Elephant', arabicVoice: 'فيل', emoji: '🐘'),
      LearningItem(id: 'monkey', englishLabel: 'Monkey', arabicLabel: 'قرد', englishVoice: 'Monkey', arabicVoice: 'قرد', emoji: '🐵'),
      LearningItem(id: 'bird', englishLabel: 'Bird', arabicLabel: 'عصفور', englishVoice: 'Bird', arabicVoice: 'عصفور', emoji: '🐦'),
    ],
    LearningMode.emotions: const [
      LearningItem(id: 'happy', englishLabel: 'Happy', arabicLabel: 'سعيد', englishVoice: 'Happy', arabicVoice: 'سعيد', emoji: '😄'),
      LearningItem(id: 'sad', englishLabel: 'Sad', arabicLabel: 'حزين', englishVoice: 'Sad', arabicVoice: 'حزين', emoji: '😢'),
      LearningItem(id: 'calm', englishLabel: 'Calm', arabicLabel: 'هادئ', englishVoice: 'Calm', arabicVoice: 'هادئ', emoji: '😌'),
      LearningItem(id: 'excited', englishLabel: 'Excited', arabicLabel: 'متحمس', englishVoice: 'Excited', arabicVoice: 'متحمس', emoji: '🤩'),
      LearningItem(id: 'sleepy', englishLabel: 'Sleepy', arabicLabel: 'نعسان', englishVoice: 'Sleepy', arabicVoice: 'نعسان', emoji: '😴'),
      LearningItem(id: 'surprised', englishLabel: 'Surprised', arabicLabel: 'مندهش', englishVoice: 'Surprised', arabicVoice: 'مندهش', emoji: '😮'),
    ],
  };

  List<ModeInfo> getModes() => modes;

  GameQuestion generateQuestion({
    required LearningMode mode,
    required int level,
    required AppLocalizations localization,
  }) {
    final items = List<LearningItem>.from(_items[mode]!);
    items.shuffle(_random);

    final optionCount = level <= 3 ? 3 : 4;
    final options = items.take(optionCount).toList()..shuffle(_random);
    final correct = options[_random.nextInt(options.length)];
    final isArabic = localization.isArabic;
    final prompt = localization.modePrompt(mode);
    final voiceLine = '$prompt. ${correct.voice(isArabic)}';

    return GameQuestion(
      prompt: prompt,
      voiceLine: voiceLine,
      correctItem: correct,
      options: options,
    );
  }
}
