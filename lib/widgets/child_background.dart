import 'package:flutter/material.dart';

class ChildBackground extends StatelessWidget {
  const ChildBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFFFF3BF),
            Color(0xFFBEE3F8),
            Color(0xFFD8F3DC),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          const Positioned(top: 40, left: 16, child: _Bubble(size: 80)),
          const Positioned(top: 96, right: 24, child: _Bubble(size: 56)),
          const Positioned(bottom: 44, left: 30, child: _Bubble(size: 48)),
          SafeArea(child: child),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(size / 2),
      ),
    );
  }
}
