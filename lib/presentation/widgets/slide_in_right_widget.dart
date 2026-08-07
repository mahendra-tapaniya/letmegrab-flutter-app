import 'package:flutter/material.dart';

class SlideInRightWidget extends StatelessWidget {
  const SlideInRightWidget({
    required this.progress,
    required this.child,
    super.key,
  });

  final double progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return Opacity(
      opacity: progress,
      child: Transform.translate(
        offset: Offset((1 - progress) * width, 0),
        child: child,
      ),
    );
  }
}
