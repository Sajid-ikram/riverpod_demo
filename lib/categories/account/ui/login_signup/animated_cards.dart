import 'package:flutter/material.dart';

class AnimatedCards extends StatefulWidget {
  final bool debitInFront;
  const AnimatedCards({
    required this.debitInFront,
    Key? key,
  }) : super(key: key);

  @override
  State<AnimatedCards> createState() => _AnimatedCardsState();
}

class _AnimatedCardsState extends State<AnimatedCards> {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOut,
      builder: (BuildContext context, double value, Widget? child) {
        return Opacity(
          opacity: value,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Transform.translate(
                offset: const Offset(0, -25),
                child: Image.asset('assets/images/card/cashback_card.png'),
              ),
              Transform.translate(
                offset: Offset(0, -25.0 * (1 - value)),
                child: Image.asset('assets/images/card/payment_card.png'),
              ),
            ],
          ),
        );
      },
    );
  }
}
