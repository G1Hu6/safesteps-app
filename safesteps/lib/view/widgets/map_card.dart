import 'package:flutter/material.dart';

class MapCard extends StatelessWidget {
  final String image;
  final String text;
  final String subText;
  const MapCard(
      {super.key,
      required this.image,
      required this.text,
      required this.subText});

  @override
  Widget build(BuildContext context) {
    final myStyle = Theme.of(context).textTheme;
    return Container(
        height: 78,
        constraints: const BoxConstraints(minWidth: 184),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(193, 0, 0, 0)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 62,
              width: 62,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(image), fit: BoxFit.cover),
                  borderRadius: BorderRadius.circular(14)),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: myStyle.labelLarge,
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  subText,
                  style: myStyle.bodyLarge!.copyWith(color: Colors.white),
                )
              ],
            )
          ],
        ));
  }
}
