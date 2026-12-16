import 'package:flutter/material.dart';

import '../app_theme.dart';

class BrandLogo extends StatelessWidget {
  final bool compact;
  final double size;
  const BrandLogo({super.key, this.compact = false, this.size = 22});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: size + 10,
        height: size + 10,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          gradient: LinearGradient(colors: [p.gradientStart, p.gradientEnd]),
        ),
        child: Text('X',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: size * 0.8)),
      ),
      if (!compact) ...[
        const SizedBox(width: 10),
        Text('InterviewX',
            style: context.text.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.3)),
      ],
    ]);
  }
}
