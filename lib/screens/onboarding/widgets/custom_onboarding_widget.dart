import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/core/utils/context_extension.dart';

class CustomOnboardingWidget extends StatelessWidget {
  final String image;
  final String title;
  final String parag;
  const CustomOnboardingWidget(
      {super.key,
      required this.image,
      required this.title,
      required this.parag});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset(AppImages.eventlyLogoVertical),
        Image.asset(
          image,
          height: context.height * 0.4,
          fit: BoxFit.fill,
        ),
        const SizedBox(
          height: 20,
        ),
        Text(title, style: AppTextStyle.bold20),
        const SizedBox(height: 28),
        Text(parag, style: AppTextStyle.medium16),
      ],
    );
  }
}
