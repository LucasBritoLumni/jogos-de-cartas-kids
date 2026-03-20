import 'package:flutter/material.dart';

class AppAnimationColor extends StatefulWidget {
  const AppAnimationColor({super.key});

  @override
  _AppAnimationColorState createState() => _AppAnimationColorState();
}

class _AppAnimationColorState extends State<AppAnimationColor>
    with SingleTickerProviderStateMixin {
   late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(-1.0 + 2 * _controller.value, 0.0),
                  end: Alignment(1.0 + 2 * _controller.value, 0.0),
                  colors: const [Colors.red, Colors.blue, Colors.green, Colors.yellow],
                ),
              ),
            );
          },
        ),
      );
  }
}