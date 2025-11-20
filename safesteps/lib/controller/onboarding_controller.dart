import 'package:flutter/material.dart';
import 'package:safesteps/view/pages/signin_screen.dart';

class OnboardingController {
  static PageController? pageController;
  static int currentIndex = 0;

  static PageController getController() {
    pageController =
        (pageController != null) ? pageController : PageController();

    return pageController!;
  }

  static updateIndex(index) {
    currentIndex = index;
  }

  static updateOnDotClicked(index) {
    currentIndex = index;
    pageController!.animateToPage(currentIndex,
        duration: const Duration(milliseconds: 500), curve: Curves.easeInCubic);
  }

  static goToNextPage(BuildContext context) {
    if (currentIndex == 2) {
      /// Go to Login Page
      Navigator.of(context).push(MaterialPageRoute(builder: (context){
         return const SigninScreen();
      }));
    } else {
      pageController!.animateToPage(currentIndex + 1,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInCubic);
    }
  }

  static skipOnboarding(BuildContext context){
    Navigator.of(context).push(MaterialPageRoute(builder: (context){
         return const SigninScreen();
      }));
  }
}
