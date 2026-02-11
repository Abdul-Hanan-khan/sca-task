import 'package:flutter/material.dart';

class Gesture extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  final bool ? avoidDuplication;
  // final VoidCallback ?onLongPress;

  const Gesture({
    Key? key,
    required this.child,
    required this.onPressed,
    this.avoidDuplication =false
    // this.onLongPress
  }) : super(key: key);

  @override
  _GestureState createState() => _GestureState();
}

class _GestureState extends State<Gesture> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() async {
    // Handle animation for tap
    await _controller.forward();
    await _controller.reverse();
    widget.avoidDuplication == true ?null:  widget.onPressed();
  }

  void _onTapDown(TapDownDetails details) {
    // Start animation on press down
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) async {
    // Reverse animation and trigger callback
    await _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    // Reverse animation if press is canceled
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap, // Handle tap gestures
      onTapDown: _onTapDown, // Start animation on press down
      onTapUp: _onTapUp, // Reverse animation on press up
      onTapCancel: _onTapCancel, // Reverse animation if press is canceled
      // onLongPress: widget.onLongPress,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}
