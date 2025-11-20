import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:safesteps/controller/alert_controller.dart';
import 'package:safesteps/model/travel_model.dart';
import 'package:safesteps/providers/user_provider.dart';
import 'package:safesteps/services/notification_service.dart';
import 'package:safesteps/utils/constants.dart';
import 'package:safesteps/view/widgets/location_input.dart';
import 'package:safesteps/view/widgets/travel_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final myStyle = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(247, 247, 249, 1),
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Consumer(
            builder: (context, ref, child) {
              final currentUser = ref.watch(userProvider);
              if (currentUser == null) {
                return const CircularProgressIndicator();
              }
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 19,
                    backgroundImage: NetworkImage(currentUser.profileImageUrl!),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    currentUser.username,
                    overflow: TextOverflow.ellipsis,
                    style: myStyle.bodyLarge,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                ],
              );
            },
          ),
        ),
        actions: [
          Container(
            height: 44,
            width: 44,
            margin: const EdgeInsets.only(right: 20),
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
                color: Colors.white, shape: BoxShape.circle),
            child: SvgPicture.asset("assets/svgs/notification.svg"),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            LocationInput(onSelectedLocation: (location) {}),
            Consumer(
              builder: (context, ref, child) {
                final currentUser = ref.watch(userProvider);
                final alertController = ref.read(alertControllerProvider);
                return ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () async {
                      // await FcmNotificationService.instance
                      //     .sendAlertNotification(
                      //         receiverToken: currentUser!.fcmToken!,
                      //         requestId: currentUser.userId,
                      //         senderId: currentUser.userId,
                      //         senderName: currentUser.username);
                      try {
                        await alertController.triggerEmergencyAlert();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Emergency alert sent successfully!'),
                          ),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error sending alert: $e'),
                          ),
                        );
                      }
                    },
                    child: const Text("ALERT !!!"));
              },
            )
          ],
        ),
      ),
    );
  }
}
