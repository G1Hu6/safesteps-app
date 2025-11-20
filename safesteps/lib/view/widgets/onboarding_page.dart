import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingPage extends StatelessWidget {
  final String imageUrl;
  final String headline;
  final String subTitle;

  const OnboardingPage(
      {super.key,
      required this.imageUrl,
      required this.headline,
      required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: MediaQuery.of(context).size.height * 0.54,
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.only(bottom: 40),
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30)),
          ),
          child: SvgPicture.asset(
            imageUrl,
            width: 400,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: headline.substring(0, headline.lastIndexOf(" ")),
                  style: GoogleFonts.aclonica(
                      fontSize: 26,
                      fontWeight: FontWeight.w400,
                      color: const Color.fromRGBO(27, 30, 40, 1)),
                  children: <TextSpan>[
                    TextSpan(
                        text: headline.substring(headline.lastIndexOf(" ")),
                        style: const TextStyle(
                          color: Color.fromRGBO(255, 112, 41, 1),
                        )),
                  ])),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: subTitle, style: Theme.of(context).textTheme.titleSmall),
          ),
        )
      ],
    );
  }
}
