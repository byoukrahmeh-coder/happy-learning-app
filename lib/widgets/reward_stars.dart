import 'package:flutter/material.dart';

class RewardStars extends StatelessWidget {
  const RewardStars({
    super.key,
    required this.count,
  });

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        3,
        (index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: AnimatedScale(
            scale: index < count ? 1 : 0.86,
            duration: Duration(milliseconds: 280 + (index * 80)),
            child: Text(
              index < count ? '⭐' : '☆',
              style: const TextStyle(fontSize: 34),
            ),
          ),
        ),
      ),
    );
  }
}
