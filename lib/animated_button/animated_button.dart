import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  const AnimatedButton({super.key});

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool isTapped = false;
  bool showText = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Elevated Button')),
      body: Center(
        child: AnimatedContainer(
          height: 40,
          width: isTapped ? 150 : 70,
          duration: Duration(milliseconds: 700),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: isTapped ? Colors.green.shade300 : Colors.brown.shade400,
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              setState(() {
                isTapped = !isTapped;
              });
              if (isTapped) {
                Future.delayed(Duration(milliseconds: 100), () {
                  if (mounted) {
                    setState(() {
                      showText = true;
                    });
                  }
                });
              } else {
                setState(() {
                  showText = false;
                });
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart, color: Colors.white),
                if (showText)
                  Text(
                    'Add to Cart',
                    style: TextStyle(color: Colors.white),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
