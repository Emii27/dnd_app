import 'package:dnd_app/widgets/icon_button.dart';
import 'package:dnd_app/widgets/progressive_text_widget.dart';
import 'package:dnd_app/widgets/slide_fade_widget.dart';
import 'package:flutter/material.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen>
    with TickerProviderStateMixin {
  final _colorTween = ColorTween(
    begin: Colors.lightBlue,
    end: Colors.deepPurple,
  );
  late final _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 500),
  );

  double startCoordY = 0.0;
  double endCoordY = 0.0;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener((status) => _onSlideAnimation(status));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Scaffold(
          extendBody: true,
          extendBodyBehindAppBar: true,
          backgroundColor: _colorTween.evaluate(_controller),
          body: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 128.0, bottom: 16.0),
                child: Column(children: _buildChildren()),
              ),
              SizedBox.expand(
                child: GestureDetector(
                  onVerticalDragStart: (details) {
                    startCoordY = details.globalPosition.dy;
                  },
                  onVerticalDragEnd: (details) {
                    endCoordY = details.globalPosition.dy;

                    _animate();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildChildren() {
    return [_buildTitle(), Spacer(), _buildButton(), Spacer(), _buildFooter()];
  }

  Widget _buildTitle() {
    final size = 32.0;
    final color = Colors.white;

    return ProgressiveTextWidget(
      controller: _controller,
      text: Text(
        'Bloup bloup bloup',
        textAlign: TextAlign.center,
        style: TextStyle(color: color, fontSize: size),
      ),
      textColor: color,
    );
  }

  Widget _buildButton() {
    final tween = Tween<Offset>(begin: Offset(0.0, -2.0), end: Offset.zero);

    return SlideFadeWidget(
      controller: _controller,
      offsetTween: tween,
      isVisibleAtStart: false,
      child: CustomIconButton(),
    );
  }

  Widget _buildFooter() {
    final size = 20.0;
    final color = Colors.white;

    return SlideFadeWidget(
      controller: _controller,
      offsetTween: Tween<Offset>(begin: Offset.zero, end: Offset(0.0, -2.5)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16.0,
        children: [
          Icon(Icons.keyboard_double_arrow_up, size: size, color: color),
          Text(
            'Swipe up to continue',
            textAlign: TextAlign.center,
            style: TextStyle(color: color, fontSize: size),
          ),
          Icon(Icons.keyboard_double_arrow_up, size: size, color: color),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSlideAnimation(AnimationStatus status) {
    debugPrint(status.name);
  }

  void _animate() {
    final delta = startCoordY - endCoordY;

    switch (delta) {
      case >= 100:
        _controller.forward();
      case <= -100:
        _controller.reverse();
    }
  }
}
