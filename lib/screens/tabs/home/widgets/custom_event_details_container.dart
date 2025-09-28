import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/widgets/custom_icon_container.dart';

class CustomEventDetailsContainer extends StatelessWidget {
  final IconData icon;
  final bool isButton;
  final String text1;
  final String? text2;
  const CustomEventDetailsContainer({super.key,required this.icon, this.isButton = false, required this.text1, this.text2});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.purpleColor)),
      child: Row(
        children: [
          CustomIconContainer(icon: icon),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text1,
                style: AppTextStyle.medium16
                    .copyWith(color: AppColors.purpleColor),
              ),
              if(isButton == false)
                Text(text2??'', style: AppTextStyle.medium16)
            ],
          ),
          const Spacer(),
          if(isButton)
            const Icon(Icons.arrow_forward_ios_rounded,color: AppColors.purpleColor,size: 20,)
        ],
      ),
    );
  }
}
