import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game_models.dart';
import '../services/app_state.dart';
import '../widgets/answer_card.dart';
import '../widgets/child_background.dart';
import '../widgets/reward_stars.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({
    super.key,
    required this.modeInfo,
  });

  final ModeInfo modeInfo;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final t = appState.t;
    final question = appState.currentQuestion;

    return Directionality(
      textDirection: appState.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text('${modeInfo.emoji} ${modeInfo.title(appState.isArabic)}'),
          backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              tooltip: t.hearAgain,
              onPressed: appState.speakCurrentQuestion,
              icon: const Icon(Icons.volume_up_rounded),
            ),
          ],
        ),
        extendBodyBehindAppBar: true,
        body: ChildBackground(
          child: question == null
              ? const SizedBox.shrink()
              : AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: appState.levelCompleted
                      ? _LevelCompleteCard(key: const ValueKey('complete'))
                      : Padding(
                          key: ValueKey(appState.questionNumber),
                          padding: const EdgeInsets.fromLTRB(20, 80, 20, 20),
                          child: Column(
                            children: [
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.94),
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '${t.level} ${appState.currentLevel} • ${t.question} ${appState.questionNumber}/5',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFFFB8500),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      question.prompt,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 26,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF3A3A5A),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      question.correctItem.voice(appState.isArabic),
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),
                              if (appState.feedbackMessage != null)
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.92),
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  child: Text(
                                    appState.feedbackMessage!,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF2A9D8F),
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 18),
                              Expanded(
                                child: GridView.builder(
                                  itemCount: question.options.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 16,
                                    mainAxisSpacing: 16,
                                    childAspectRatio: 1.08,
                                  ),
                                  itemBuilder: (context, index) {
                                    final item = question.options[index];
                                    return AnswerCard(
                                      item: item,
                                      isArabic: appState.isArabic,
                                      onTap: () async {
                                        final finished =
                                            await context.read<AppState>().answerQuestion(item);
                                        if (finished && context.mounted) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(content: Text(t.progressSaved)),
                                          );
                                        }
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
      ),
    );
  }
}

class _LevelCompleteCard extends StatelessWidget {
  const _LevelCompleteCard({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final t = appState.t;
    final stars = appState.currentStarReward();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 72)),
              const SizedBox(height: 12),
              Text(
                t.complete,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF3A3A5A),
                ),
              ),
              const SizedBox(height: 14),
              RewardStars(count: stars),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: appState.replayLevel,
                child: Text(t.replay),
              ),
              const SizedBox(height: 10),
              FilledButton.tonal(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(t.backToLevels),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
