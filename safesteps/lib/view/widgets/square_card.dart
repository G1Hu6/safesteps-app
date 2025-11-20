import 'package:flutter/material.dart';

class SquareCard extends StatelessWidget {
  final String image;
  const SquareCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover)),
    );
  }
}
