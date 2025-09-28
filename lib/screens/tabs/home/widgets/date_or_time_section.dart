import 'package:event_planning_app/core/imports.dart';

class DateOrTimeSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String info;
  final Function()? onTap;
  const DateOrTimeSection({super.key, required this.icon, required this.title, required this.info, this.onTap, });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
                  Icon(icon,color: AppColors.whiteColor),
                  const SizedBox(width: 10),
                  Text(title,style: AppTextStyle.medium16),
                  const Spacer(),
                  InkWell(
                    onTap: onTap,
                    child: Text(info,style: AppTextStyle.medium16.copyWith(color: AppColors.purpleColor)))
                ],);
  }
}