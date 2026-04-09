import 'package:flutter/material.dart';

class LevelCard extends StatelessWidget {
  const LevelCard({
    super.key,
    required this.level,
    required this.stars,
    required this.locked,
    required this.onTap,
  });

  final int level;
  final int stars;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: locked ? const Color(0xFFF1F5F9) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: locked ? const Color(0xFFCBD5E1) : const Color(0xFFFFC8DD),
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x18000000),
              blurRadius: 12,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(locked ? '🔒' : '🎮', style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 8),
            Text(
              '$level',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: locked ? const Color(0xFF94A3B8) : const Color(0xFF3A3A5A),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Text(
                  index < stars ? '⭐' : '☆',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
