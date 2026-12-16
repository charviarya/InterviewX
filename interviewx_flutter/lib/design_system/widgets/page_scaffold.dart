import 'package:flutter/material.dart';

import '../tokens.dart';

/// Scrollable, centred, max-width page body with responsive padding.
class PageBody extends StatelessWidget {
  final List<Widget> children;
  final double maxWidth;
  const PageBody({super.key, required this.children, this.maxWidth = 1100});

  @override
  Widget build(BuildContext context) => ListView(
        padding: EdgeInsets.symmetric(
            horizontal: context.pagePadding, vertical: Gaps.lg),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ],
      );
}
