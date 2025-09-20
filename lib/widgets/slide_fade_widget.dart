import 'package:flutter/material.dart';

class SlideFadeWidget extends AnimatedWidget {
  final Widget? child;
  final _offsetTween = Tween<Offset>(
    begin: Offset.zero,
    end: Offset(0.0, -2.5),
  );
  final _opacityTween = Tween<double>(begin: 1.0, end: 0.0);

  SlideFadeWidget({
    super.key,
    required AnimationController controller,
    this.child,
  }) : super(
         listenable: CurvedAnimation(parent: controller, curve: Curves.ease),
       );

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;

    return Opacity(
      opacity: _opacityTween.evaluate(animation),
      child: FractionalTranslation(
        translation: _offsetTween.evaluate(animation),
        child: child,
      ),
    );
  }
}
