import '../models/app_language.dart';
import '../models/game_models.dart';

class AppLocalizations {
  AppLocalizations(this.language);

  final AppLanguage language;

  bool get isArabic => language.isArabic;

  String get appTitle => isArabic ? 'التعلم السعيد 🌈' : 'Happy Learning 🌈';
  String get splashSubtitle =>
      isArabic ? 'العب وتعلّم وابتسم' : 'Play, learn and smile';
  String get homeGreeting =>
      isArabic ? 'مرحبًا! لنلعب ونتعلم' : 'Welcome! Let’s play and learn';
  String get homeHint => isArabic
      ? 'اختر نشاطًا ممتعًا لطفلك'
      : 'Choose a fun activity for your child';
  String get settings => isArabic ? 'الإعدادات' : 'Settings';
  String get chooseLevel =>
      isArabic ? 'اختر مستوى للبدء' : 'Choose a level to begin';
  String get freeLevelsHint => isArabic
      ? 'المستويات 1 إلى 5 مجانية'
      : 'Levels 1 to 5 are free';
  String get premiumLevelsHint => isArabic
      ? 'المستويات 6 إلى 12 تحتاج Premium'
      : 'Levels 6 to 12 need Premium';
  String get locked => isArabic ? 'مغلق' : 'Locked';
  String get restorePurchases =>
      isArabic ? 'استعادة المشتريات' : 'Restore Purchases';
  String get buyPremium => isArabic ? 'شراء Premium' : 'Buy Premium';
  String get premiumTitle =>
      isArabic ? 'افتح جميع المستويات 🔓' : 'Unlock All Levels 🔓';
  String get premiumDescription => isArabic
      ? 'شراء مرة واحدة لفتح جميع المستويات بشكل دائم'
      : 'One-time purchase to unlock all levels forever';
  String get oneTimePurchase =>
      isArabic ? 'شراء مرة واحدة' : 'One-time purchase';
  String get parentGateTitle =>
      isArabic ? 'بوابة الوالدين' : 'Parent Gate';
  String get parentGateBody => isArabic
      ? 'هذا القسم للوالدين فقط. أجب عن السؤال للمتابعة.'
      : 'This section is for parents only. Solve the question to continue.';
  String get continueText => isArabic ? 'متابعة' : 'Continue';
  String get cancelText => isArabic ? 'إلغاء' : 'Cancel';
  String get answerHint => isArabic ? 'اكتب الإجابة' : 'Enter answer';
  String get wrongParentAnswer =>
      isArabic ? 'إجابة غير صحيحة' : 'Incorrect answer';
  String get languageLabel => isArabic ? 'اللغة' : 'Language';
  String get soundLabel => isArabic ? 'الصوت والنطق' : 'Sound and Voice';
  String get musicLabel =>
      isArabic ? 'الموسيقى الهادئة' : 'Soft Background Music';
  String get greatJob => isArabic ? 'أحسنت! 🎉' : 'Great job! 🎉';
  String get tryAgain => isArabic ? 'حاول مرة أخرى 😊' : 'Try again 😊';
  String get replay => isArabic ? 'إعادة اللعب' : 'Replay';
  String get backToLevels =>
      isArabic ? 'العودة إلى المستويات' : 'Back to Levels';
  String get complete => isArabic ? 'أكملت المستوى!' : 'You completed the level!';
  String get stars => isArabic ? 'النجوم' : 'Stars';
  String get level => isArabic ? 'المستوى' : 'Level';
  String get question => isArabic ? 'سؤال' : 'Question';
  String get hearAgain => isArabic ? 'استمع مرة أخرى' : 'Hear Again';
  String get storeUnavailable => isArabic
      ? 'المتجر غير متاح الآن'
      : 'The store is not available right now';
  String get purchasePending => isArabic
      ? 'يتم تجهيز الشراء...'
      : 'Preparing your purchase...';
  String get progressSaved =>
      isArabic ? 'تم حفظ التقدم' : 'Progress saved';
  String get unlockedForever =>
      isArabic ? 'تم فتح جميع المستويات' : 'All levels are unlocked';

  String modePrompt(LearningMode mode) {
    switch (mode) {
      case LearningMode.letters:
        return isArabic ? 'اضغط على الحرف الصحيح' : 'Tap the correct letter';
      case LearningMode.numbers:
        return isArabic ? 'اضغط على الرقم الصحيح' : 'Tap the correct number';
      case LearningMode.shapes:
        return isArabic ? 'اضغط على الشكل الصحيح' : 'Tap the correct shape';
      case LearningMode.colors:
        return isArabic ? 'اضغط على اللون الصحيح' : 'Tap the correct color';
      case LearningMode.animals:
        return isArabic ? 'اضغط على الحيوان الصحيح' : 'Tap the correct animal';
      case LearningMode.emotions:
        return isArabic ? 'اضغط على الشعور الصحيح' : 'Tap the correct emotion';
    }
  }
}
