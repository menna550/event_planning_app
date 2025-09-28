import 'package:event_planning_app/core/imports.dart';

class CustomListOfEvents extends StatelessWidget {
  final List<EventModel> eventsList;
  const CustomListOfEvents({super.key, required this.eventsList,});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      sliver: SliverList.separated(
          itemCount: eventsList.length,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 16);
          },
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                //ToDo : got to edit screen 
              Navigator.pushNamed(context,AppRoutes.eventDetailsScreen,arguments:eventsList[index] );
              },
              child: EventItem(
                eventModel: eventsList[index],
              ),
            );
          }),
    );
  }
}
