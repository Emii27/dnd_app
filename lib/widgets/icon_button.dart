import 'package:flutter/material.dart';

class CustomIconButton extends StatefulWidget {
  const CustomIconButton({super.key});

  @override
  State<CustomIconButton> createState() => _CustomIconButtonState();
}

class _CustomIconButtonState extends State<CustomIconButton>
    with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200), // Adjust duration as needed
  );

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: CurvedAnimation(parent: _controller, curve: Curves.ease),
      builder: (context, child) {
        return ScaleTransition(
          scale: Tween<double>(begin: 1.0, end: 0.85).animate(_controller),
          child: IconButton.filled(
            iconSize: 42.0,
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.red),
            ),
            onPressed: _onPressed,
            icon: const Icon(Icons.home_filled),
          ),
        );
      },
    );
  }

  void _onPressed() {
    _controller.repeat(reverse: true, count: 2);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
