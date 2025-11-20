import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:safesteps/model/travel_model.dart';
import 'package:safesteps/view/widgets/glass_button.dart';

class TravelCard extends StatelessWidget {
  final Travel travel;
  final Function() onTap;
  const TravelCard({super.key, required this.travel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final myStyle = Theme.of(context).textTheme;
    return Stack(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 384,
            width: 268,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            margin: const EdgeInsets.only(left: 20, bottom: 20, top: 10),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    offset: Offset(0, 6),
                    blurRadius: 16,
                    color: Color.fromRGBO(180, 188, 201, 0.12),
                  )
                ]),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 286,
                  width: 240,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                          image: AssetImage(travel.image!), fit: BoxFit.cover)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        travel.name!,
                        style: myStyle.titleSmall!.copyWith(
                            color: const Color.fromRGBO(27, 30, 40, 1),
                            fontWeight: FontWeight.w600),
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rate_rounded,
                            color: Color.fromRGBO(255, 211, 54, 1),
                          ),
                          Text(
                            "${travel.ratting}",
                            style: myStyle.titleSmall!.copyWith(
                                color: const Color.fromRGBO(27, 30, 40, 1)),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    Row(
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              color: Color.fromRGBO(125, 132, 141, 1),
                              size: 16,
                            ),
                            Text(travel.location!, style: myStyle.bodyMedium),
                            const SizedBox(
                              height: 24,
                            )
                          ],
                        ),
                      ],
                    ),
                    const Positioned(
                      left: 175,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundImage:
                            AssetImage("assets/images/profile1.png"),
                      ),
                    ),
                    const Positioned(
                      left: 190,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundImage:
                            AssetImage("assets/images/profile2.png"),
                      ),
                    ),
                    const Positioned(
                      left: 200,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundImage:
                            AssetImage("assets/images/profile.png"),
                      ),
                    ),
                    const Positioned(
                      left: 210,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Color.fromARGB(255, 167, 191, 233),
                        child: Text(
                          "50+",
                          style: TextStyle(fontSize: 9),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        Positioned(
          top: 35,
          left: 225,
          child: GlassButton(
              icon: SvgPicture.asset("assets/svgs/bookmark.svg"),
              onTap: () {},
              radius: 17),
        ),
      ],
    );
  }
}
