import 'package:flutter/material.dart';

class SlideFadeWidget extends AnimatedWidget {
  final Widget? child;
  final Tween<Offset> offsetTween;
  final Tween<double> opacityTween;

  const SlideFadeWidget._({
    super.key,
    required super.listenable,
    this.child,
    required this.offsetTween,
    required this.opacityTween,
  });

  SlideFadeWidget({
    Key? key,
    required AnimationController controller,
    Widget? child,
    required Tween<Offset> offsetTween,
    bool isVisibleAtStart = true,
  }) : this._(
         key: key,
         listenable: CurvedAnimation(parent: controller, curve: Curves.ease),
         child: child,
         offsetTween: offsetTween,
         opacityTween: isVisibleAtStart
             ? Tween<double>(begin: 1.0, end: 0.0)
             : Tween<double>(begin: 0.0, end: 1.0),
       );

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;

    return Opacity(
      opacity: opacityTween.evaluate(animation),
      child: FractionalTranslation(
        translation: offsetTween.evaluate(animation),
        child: child,
      ),
    );
  }
}
