import 'package:event_planning_app/core/imports.dart';

class EventCatecoryItem extends StatelessWidget {
  final int selectedIndex;
  final int index;
  final Function()? onTap;
  final List<String> listCategoryName;
  final List<IconData> listCategoryIcon;
  const EventCatecoryItem(
      {super.key,
      required this.selectedIndex,
      required this.index,
      this.onTap, required this.listCategoryName,required this.listCategoryIcon});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10.5, horizontal: 16),
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
            color: selectedIndex == index
                ? AppColors.purpleColor
                : Colors.transparent,
            borderRadius: BorderRadius.circular(38),
            border: Border.all(color: AppColors.purpleColor)),
        child: Row(
          children: [
            Icon(
              listCategoryIcon[index],
              color: AppColors.whiteColor,
            ),
            const SizedBox(width: 8),
            Text(
              listCategoryName[index],
              style: AppTextStyle.bold16.copyWith(color: AppColors.whiteColor),
            )
          ],
        ),
      ),
    );
  }
}
