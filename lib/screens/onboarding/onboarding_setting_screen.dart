import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/core/utils/context_extension.dart';

class OnboardingSettingScreen extends StatelessWidget {
  const OnboardingSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomOnboardingWidget(
                image: AppImages.firstOnboardingImage,
                title: context.text.onboarding1_title,
                parag: context.text.onboarding1_paragraf,
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(context.text.language, style: AppTextStyle.medium20),
                  const CustomSwitchButton(
                    image1: AppImages.lr,
                    image2: AppImages.egypt,
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(context.text.theme, style: AppTextStyle.medium20),
                  const CustomSwitchButton(
                    image1: AppImages.sun,
                    image2: AppImages.moon,
                  ),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: ElevatedButton(
                  onPressed: () {
                        context.pushReplacementNamed(AppRoutes.onboardingScreen);
                  },
                  child: Text(context.text.start),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
