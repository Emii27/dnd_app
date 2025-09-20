import 'package:flutter/material.dart';

class ProgressiveTextWidget extends AnimatedWidget {
  final Text text;
  final Color textColor;
  final _tween = Tween<double>(begin: 0.0, end: 1.0);

  ProgressiveTextWidget({
    super.key,
    required AnimationController controller,
    required this.text,
    required this.textColor,
  }) : super(
         listenable: CurvedAnimation(parent: controller, curve: Curves.linear),
       );

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;

    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          colors: [textColor, Colors.transparent],
          stops: [_tween.evaluate(animation), _tween.evaluate(animation) * 2],
        ).createShader(bounds);
      },
      blendMode: BlendMode.dstIn,
      child: text,
    );
  }
}
