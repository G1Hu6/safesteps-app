import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:safesteps/providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final myStyle = Theme.of(context).textTheme;
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: const Color.fromRGBO(247, 247, 249, 1),
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          title: Text(
            "Profile",
            style: myStyle.titleMedium,
          ),
          actions: [
            SvgPicture.asset("assets/svgs/pedit.svg"),
            const SizedBox(
              width: 20,
            ),
            IconButton(
                onPressed: () {
                  FirebaseAuth.instance.signOut();
                },
                icon: const Icon(Icons.logout))
          ],
        ),
        body: Column(
          children: [
            const SizedBox(
              height: 25,
            ),
            Consumer(builder: (context, ref, child) {
              final currentUser = ref.watch(userProvider);
              return Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundImage:
                        NetworkImage(currentUser!.profileImageUrl!),
                  ),
                  Text(
                    currentUser.username,
                    style: myStyle.headlineMedium,
                  ),
                  Text(
                    currentUser.email,
                    style: myStyle.bodyMedium,
                  ),
                ],
              );
            }),
            Container(
              height: 280,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: const <BoxShadow>[
                    BoxShadow(
                        offset: Offset(0, 6),
                        blurRadius: 20,
                        color: Color.fromARGB(21, 158, 158, 158))
                  ]),
              child: ListView(
                padding: const EdgeInsets.only(top: 0),
                children: [
                  ListTile(
                    leading: SvgPicture.asset("assets/svgs/s1.svg"),
                    title: Text(
                      "Bookmarked",
                      style: myStyle.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    trailing: const Icon(
                      Icons.navigate_next_outlined,
                      color: Colors.grey,
                    ),
                  ),
                  const Divider(
                    thickness: 2,
                    color: Color.fromRGBO(247, 247, 249, 1),
                  ),
                  ListTile(
                    leading: SvgPicture.asset("assets/svgs/edit.svg"),
                    title: Text(
                      "Previous Trips",
                      style: myStyle.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    trailing: const Icon(
                      Icons.navigate_next_outlined,
                      color: Colors.grey,
                    ),
                  ),
                  const Divider(
                    thickness: 2,
                    color: Color.fromRGBO(247, 247, 249, 1),
                  ),
                  ListTile(
                    leading: SvgPicture.asset("assets/svgs/s3.svg"),
                    title: Text(
                      "Settings",
                      style: myStyle.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    trailing: const Icon(
                      Icons.navigate_next_outlined,
                      color: Colors.grey,
                    ),
                  ),
                  const Divider(
                    thickness: 2,
                    color: Color.fromRGBO(247, 247, 249, 1),
                  ),
                  ListTile(
                    leading: SvgPicture.asset("assets/svgs/s4.svg"),
                    title: Text(
                      "Version",
                      style: myStyle.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    trailing: const Icon(
                      Icons.navigate_next_outlined,
                      color: Colors.grey,
                    ),
                  ),
                  const Divider(
                    thickness: 2,
                    color: Color.fromRGBO(247, 247, 249, 1),
                  ),
                  ListTile(
                    leading: SvgPicture.asset("assets/svgs/s4.svg"),
                    title: Text(
                      "Search",
                      style: myStyle.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    trailing: const Icon(
                      Icons.navigate_next_outlined,
                      color: Colors.grey,
                    ),
                  ),
                  const Divider(
                    thickness: 2,
                    color: Color.fromRGBO(247, 247, 249, 1),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
