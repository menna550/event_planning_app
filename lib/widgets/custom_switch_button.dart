import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/core/utils/context_extension.dart';

class CustomSwitchButton extends StatefulWidget {
  final String image1;
  final String image2;
  const CustomSwitchButton(
      {super.key,
      required this.image1,
      required this.image2});

  @override
  State<CustomSwitchButton> createState() => _CustomSwitchButtonState();
}

class _CustomSwitchButtonState extends State<CustomSwitchButton> {
  bool firstSelected = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.04,
      width: context.height * 0.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.purpleColor, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              setState(() {
                firstSelected = true;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: firstSelected
                      ? AppColors.purpleColor
                      : Colors.transparent),
              child: Image.asset(
                widget.image1,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                firstSelected = false;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: firstSelected
                      ? Colors.transparent
                      : AppColors.purpleColor),
              child: Image.asset(
                widget.image2,
              ),
            ),
          )
        ],
      ),
    );
  }
}
