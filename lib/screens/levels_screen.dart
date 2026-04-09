import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game_models.dart';
import '../services/app_state.dart';
import '../widgets/child_background.dart';
import '../widgets/level_card.dart';
import '../widgets/paywall_dialog.dart';
import 'game_screen.dart';

class LevelsScreen extends StatelessWidget {
  const LevelsScreen({
    super.key,
    required this.modeInfo,
  });

  final ModeInfo modeInfo;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final t = appState.t;

    return Directionality(
      textDirection: appState.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(modeInfo.title(appState.isArabic)),
          backgroundColor: Colors.transparent,
        ),
        extendBodyBehindAppBar: true,
        body: ChildBackground(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 80, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.chooseLevel,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF3A3A5A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${t.freeLevelsHint}. ${t.premiumLevelsHint}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    itemCount: 12,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (context, index) {
                      final level = index + 1;
                      final locked = appState.isLevelLocked(level);
                      return LevelCard(
                        level: level,
                        stars: appState.starsForLevel(level),
                        locked: locked,
                        onTap: () async {
                          if (locked) {
                            await showDialog<void>(
                              context: context,
                              builder: (_) => PaywallDialog(
                                title: appState.productTitle(),
                                description: appState.productDescription(),
                                priceText: appState.productPrice(),
                                parentGateTitle: t.parentGateTitle,
                                parentGateBody: t.parentGateBody,
                                answerHint: t.answerHint,
                                continueText: t.continueText,
                                cancelText: t.cancelText,
                                errorText: t.wrongParentAnswer,
                                restoreText: t.restorePurchases,
                                buyText: t.buyPremium,
                                oneTimePurchaseText: t.oneTimePurchase,
                                onRestore: () async {
                                  await appState.restorePurchases();
                                  if (context.mounted && appState.premiumUnlocked) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(t.unlockedForever)),
                                    );
                                  }
                                },
                                onPurchase: () async {
                                  final success = await appState.buyPremium();
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          success
                                              ? t.purchasePending
                                              : t.storeUnavailable,
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            );
                            return;
                          }

                          await appState.startLevel(level);
                          if (!context.mounted) {
                            return;
                          }

                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => GameScreen(modeInfo: modeInfo),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
