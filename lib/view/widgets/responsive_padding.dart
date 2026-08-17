import 'package:flutter/material.dart';

class ResponsivePadding extends StatelessWidget {
  final Widget child;

  const ResponsivePadding({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double maxWidth = constraints.maxWidth;
        final double horizontal =
            maxWidth >= 900
                ? 96
                : maxWidth >= 600
                ? 48
                : 20;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: 20),
          child: child,
        );
      },
    );
  }
}
