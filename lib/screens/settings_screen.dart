import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/app_state.dart';
import '../widgets/child_background.dart';
import '../widgets/language_toggle.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final t = appState.t;

    return Directionality(
      textDirection: appState.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.settings),
          backgroundColor: Colors.transparent,
        ),
        extendBodyBehindAppBar: true,
        body: ChildBackground(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 80, 20, 20),
            children: [
              _SettingsTile(
                title: t.languageLabel,
                child: LanguageToggle(
                  isArabic: appState.isArabic,
                  onPressed: appState.toggleLanguage,
                ),
              ),
              const SizedBox(height: 14),
              _SettingsTile(
                title: t.soundLabel,
                child: Switch(
                  value: appState.soundEnabled,
                  onChanged: appState.setSoundEnabled,
                ),
              ),
              const SizedBox(height: 14),
              _SettingsTile(
                title: t.musicLabel,
                child: Switch(
                  value: appState.musicEnabled,
                  onChanged: appState.setMusicEnabled,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: Color(0xFF3A3A5A),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
