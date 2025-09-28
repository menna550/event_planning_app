import 'package:event_planning_app/core/imports.dart';

class ButtonSection extends StatelessWidget {
  final String title;
  final String buttonText;
  final Function()? onPressed;
  const ButtonSection(
      {super.key,
      required this.title,
      required this.buttonText,
      this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: AppTextStyle.bold20.copyWith(color: AppColors.whiteColor)),
          const SizedBox(height: 16),
          InkWell(
            splashColor: Colors.transparent,
            onTap: onPressed,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.purpleColor),
                  borderRadius: BorderRadius.circular(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    buttonText,
                    style: AppTextStyle.bold20,
                  ),
                  const Icon(
                    Icons.arrow_drop_down,
                    size: 30,
                    color: AppColors.purpleColor,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
