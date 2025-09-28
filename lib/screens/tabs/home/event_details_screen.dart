import 'package:event_planning_app/core/imports.dart';
import 'package:intl/intl.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final event = context.getArguments<EventModel>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(context.text.event_details, style: AppTextStyle.regular22),
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AppColors.purpleColor,
            )),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => CreateEventScreen(
                      editEvent: event,
                    ),
                  ),
                );
              },
              icon: Image.asset(AppImages.pinIcon)),
          IconButton(onPressed: () { _deleteEvent(context,event); }, icon: Image.asset(AppImages.binIcon)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(event.image, height: context.height * 0.25),
              const SizedBox(height: 16),
              Text(
                event.title,
                style: AppTextStyle.medium24,
              ),
              const SizedBox(height: 16),
              CustomEventDetailsContainer(
                icon: Icons.calendar_month_outlined,
                text1: DateFormat('d MMMM yyyy').format(event.dateTime!),
                text2: event.eventTime,
              ),
              const SizedBox(height: 16),
              const CustomEventDetailsContainer(
                icon: Icons.my_location_outlined,
                text1: 'Cairo , Egypt',
                isButton: true,
              ),
              const SizedBox(height: 16),
              Container(
                  clipBehavior: Clip.antiAlias,
                  height: context.height * 0.4,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(16)),
                  child: Image.asset(
                    AppImages.map,
                    fit: BoxFit.cover,
                  )),
              const SizedBox(height: 16),
              Text(context.text.description, style: AppTextStyle.medium16),
              const SizedBox(height: 8),
              Text(event.description, style: AppTextStyle.medium16),
            ],
          ),
        ),
      ),
    );
  }
  
  Future<void> _deleteEvent(BuildContext context,EventModel event) async{
    context.showLoading();
    try{
        await FirestoreService.deleteEvent(eventModel: event).
    //     timeout(
    //   const Duration(milliseconds: 500),
    //   onTimeout: () {
    //     context.showSnackBar(context.text.event_deleted,isError: true);
    //     context.pushReplacementNamed(AppRoutes.bottomNavBarScreen);
    //   },
    // );
    then((value) {
          context.showSnackBar(context.text.event_deleted,isError: true);
        context.pushReplacementNamed(AppRoutes.bottomNavBarScreen);
    },);
    }catch (e){
      print('$e');
    }
    
  }
}
