import 'package:flutter/material.dart';

class GlassButton extends StatelessWidget {
  final Widget icon;
  final double radius;
  final Function() onTap;

  const GlassButton(
      {super.key,
      required this.icon,
      required this.onTap,
      required this.radius});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: radius * 2,
        width: radius * 2,
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
            shape: BoxShape.circle, color: Color.fromRGBO(27, 30, 40, 0.27)),
        child: icon,
      ),
    );
  }
}
