import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:safesteps/controller/onboarding_controller.dart';
import 'package:safesteps/utils/constants.dart';
import 'package:safesteps/view/widgets/onboarding_page.dart';

final pageController = PageController();

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Scrollling Onboarding pages
          PageView(
            controller: OnboardingController.getController(),
            onPageChanged: (index) {
              setState(() {
                OnboardingController.updateIndex(index);
              });
            },
            children: const [
              OnboardingPage(
                  imageUrl: "assets/svgs/onboarding1.svg",
                  headline: "Welcome to SafeSteps!",
                  subTitle: "Step into a world where your safety comes first"),
              OnboardingPage(
                  imageUrl: "assets/svgs/onboarding2.svg",
                  headline: "Instant Alerts When You Need Them Most",
                  subTitle:
                      "Real-time tracking and emergency alerts help you stay safe and connected. And may more..."),
              OnboardingPage(
                  imageUrl: "assets/svgs/onboarding3.svg",
                  headline: "Join a Community of Strong Women",
                  subTitle:
                      "Connect, share, and help each other stay safe. We’re stronger together"),
            ],
          ),

          /// Skip Button
          Positioned(
            left: MediaQuery.of(context).size.width - 77,
            top: 50,
            child: TextButton(
                onPressed: () {
                  OnboardingController.skipOnboarding(context);
                },
                child: Text(
                  "Skip",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(color: const Color.fromARGB(255, 4, 42, 68)),
                )),
          ),

          /// Smooth Page Indicator
          Positioned(
            top: MediaQuery.of(context).size.height * 0.81,
            left: 140,
            child: SmoothPageIndicator(
                controller: OnboardingController.getController(),
                onDotClicked: OnboardingController.updateOnDotClicked,
                count: 3,
                effect: ExpandingDotsEffect(
                    activeDotColor: AppColor.kprimaryColor,
                    expansionFactor: 4,
                    dotHeight: 10,
                    dotWidth: 10,
                    dotColor: const Color.fromRGBO(202, 234, 255, 1))),
          ),

          /// Floating Button Next
          Positioned(
            top: MediaQuery.of(context).size.height * 0.87,
            left: 20,
            child: ElevatedButton(
                onPressed: () {
                  OnboardingController.goToNextPage(context);
                },
                child: Text(
                  (OnboardingController.currentIndex == 0)
                      ? "Get Started"
                      : "Next",
                  style: Theme.of(context).textTheme.labelLarge,
                )),
          ),
        ],
      ),
    );
  }
}
