import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/core/utils/context_extension.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> onboardingScreens = [
      CustomOnboardingWidget(
          image: AppImages.secondOnboardingImage,
          title: context.text.onboarding2_title,
          parag: context.text.onboarding2_paragraf),
      CustomOnboardingWidget(
          image: AppImages.thirdOnboardingImage,
          title: context.text.onboarding3_title,
          parag: context.text.onboarding3_paragraf),
      CustomOnboardingWidget(
          image: AppImages.fourthOnboardingImage,
          title: context.text.onboarding4_title,
          parag: context.text.onboarding4_paragraf),
    ];
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: PageView.builder(
                  itemBuilder: (context, index) {
                    return onboardingScreens[index];
                  },
                  itemCount: onboardingScreens.length,
                  onPageChanged: (value) {
                    setState(() {
                      currentIndex = value;
                    });
                  },
                  controller: _controller,
                ),
              ),
              BuildSmoothPageIndicator(controller: _controller, currentIndex: currentIndex),
            ],
          ),
        ),
      ),
    );
  }
}


