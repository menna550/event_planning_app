import 'package:event_planning_app/core/imports.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BuildSmoothPageIndicator extends StatelessWidget {
  final PageController controller;
  final int currentIndex;
  const BuildSmoothPageIndicator({super.key, required this.controller, required this.currentIndex,});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
            onPressed: () {
              controller.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut);
            },
            icon: Icon(
              Icons.arrow_circle_left_outlined,
              color: currentIndex == 0
                  ? Colors.transparent
                  : AppColors.purpleColor,
              size: 32,
            )),
        SmoothPageIndicator(
          controller: controller,
          count: 3,
          effect:
              const ExpandingDotsEffect(dotHeight: 8, dotWidth: 8),
        ),

        IconButton(
            onPressed: () async{
              currentIndex == 2 ? 
              await finishOnboarding(context):
              controller.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut);
            },
            icon: const Icon(
              Icons.arrow_circle_right_outlined,
              color: AppColors.purpleColor,
              size: 32,
            )),
      ],
    );
  }
  Future<void> finishOnboarding(context)async{
    final pref =  await SharedPreferences.getInstance();
    pref.setBool('seenOnboarding', true);
    Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
  }
}