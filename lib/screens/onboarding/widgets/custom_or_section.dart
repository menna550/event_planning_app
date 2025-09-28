import 'package:event_planning_app/core/imports.dart';

class CustomOrSection extends StatelessWidget {
  const CustomOrSection({super.key});

  @override
  Widget build(BuildContext context) {
    var text = AppLocalizations.of(context);
    return Row(
      children: [
        const Expanded(
            child: Divider(
          color: AppColors.purpleColor,
          indent: 26,
          endIndent: 16,
        )),
        Text(
          text!.or,
          style: AppTextStyle.medium16.copyWith(color: AppColors.purpleColor),
        ),
        const Expanded(
            child: Divider(
          color: AppColors.purpleColor,
          indent: 16,
          endIndent: 26,
        )),
      ],
    );
  }
}
