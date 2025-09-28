import 'package:event_planning_app/core/imports.dart';
import 'package:intl/intl.dart';

class EventItem extends StatelessWidget {
  final EventModel eventModel;
  const EventItem({super.key, required this.eventModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.25,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.purpleColor),
          image:
              DecorationImage(image: AssetImage(eventModel.image))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.transparent),
              child: RichText(
                  text: TextSpan(children: [
                TextSpan(text: '${eventModel.dateTime!.day}\n', style: AppTextStyle.bold20),
                TextSpan(
                  text: DateFormat('MMM').format(eventModel.dateTime!),
                  style: AppTextStyle.bold14
                      .copyWith(color: AppColors.purpleColor),
                )
              ]))),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.mainDarkColor),
            child: Row(
              children: [
                Expanded(
                    child: Text(eventModel.description,
                        style: AppTextStyle.bold14)),
                IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.favorite_border_outlined,
                      color: AppColors.purpleColor,
                    ))
              ],
            ),
          )
        ],
      ),
    );
  }
}
