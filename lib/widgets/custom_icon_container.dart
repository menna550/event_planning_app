import 'package:event_planning_app/core/imports.dart';

class CustomIconContainer extends StatelessWidget {
  final IconData icon;

  const CustomIconContainer({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: AppColors.purpleColor,
                borderRadius: BorderRadius.circular(8)),
            child: Icon(
              icon,
              color: AppColors.mainDarkColor,
            ),
          );
  }
}