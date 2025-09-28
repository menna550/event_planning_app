import 'package:event_planning_app/core/imports.dart';

class CustomUnderlineText extends StatelessWidget {
  final String underlinedText;
  final String? text;
  final Function()? onTap;
  const CustomUnderlineText(
      {super.key,
      required this.underlinedText,
      this.onTap,
      this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: text == null ? MainAxisAlignment.end:MainAxisAlignment.center,
      children: [
        Text(
          text ?? '',
          style: AppTextStyle.medium16,
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            underlinedText,
            style: AppTextStyle.bold16.copyWith(
                fontStyle: FontStyle.italic,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.purpleColor),
          ),
        ),
      ],
    );
  }
}
