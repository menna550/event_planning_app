import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/screens/tabs/home/widgets/date_or_time_section.dart';
import 'package:intl/intl.dart';

class CreateEventScreen extends StatefulWidget {
  final EventModel? editEvent;
  const CreateEventScreen({super.key, this.editEvent});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int _selectedIndex = 0;
  String _selectedImage = '';
  String _selectedEventName ='';
  DateTime? _selectedDate;
  String? _formatedDate;
  TimeOfDay? _selectedTime;
  String? _formatedTime;
  @override
  void initState() {
    super.initState();
    if(widget.editEvent != null){
      _titleController.text = widget.editEvent!.title;
      _descriptionController.text = widget.editEvent!.description;
      _selectedImage = widget.editEvent!.image;
      _selectedDate = widget.editEvent!.dateTime;
      _formatedDate = DateFormat('dd/MM/yyyy').format(_selectedDate!);
      _formatedTime = widget.editEvent!.eventTime;
      _selectedIndex = AppConstants.eventImagesName.indexOf(_selectedImage);
    }
  }


  @override
  Widget build(BuildContext context) {
    _selectedImage = AppConstants.eventImagesName[_selectedIndex];
    _selectedEventName = AppConstants.getEventsNameList(context)[_selectedIndex];
    return SafeArea(
      child: GestureDetector(
        onTap:(){
          FocusScope.of(context).unfocus();},
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            centerTitle: true,
            title: Text(
              widget.editEvent == null ?
              context.text.create_event: context.text.edit_event,
              style: AppTextStyle.regular22,
            ),
            leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: AppColors.purpleColor,
                )),
          ),
          body: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(_selectedImage,height: context.height * 0.25),
                  const SizedBox(height: 16),
                  Container(
                    margin: const EdgeInsets.only(left: 16),
                    height: context.height * 0.05,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: AppConstants.eventIcons.length,
                      itemBuilder: (context, index) {
                        return EventCatecoryItem(
                          listCategoryName: AppConstants.getEventsNameList(context),
                          listCategoryIcon: AppConstants.eventIcons,
                          selectedIndex: _selectedIndex,
                          index: index,
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                          );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              context.text.title,
                              style: AppTextStyle.medium16,
                            ),
                            const SizedBox(height: 8),
                            CustomTextFormField(
                              controller: _titleController,
                              text: context.text.title,
                              icon: AppImages.editIcon,
                              textColor: AppColors.whiteColor,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Add event title';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            Text(
                              context.text.description,
                              style: AppTextStyle.medium16,
                            ),
                            const SizedBox(height: 8),
                            CustomTextFormField(
                              controller: _descriptionController,
                              text: context.text.description,
                              textColor: AppColors.whiteColor,
                              maxLines: 4,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Add event description';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            DateOrTimeSection(
                              icon: Icons.calendar_month_outlined,
                              title: context.text.event_date,
                              info:  _formatedDate ?? context.text.choose_date,
                              onTap: () {
                                _chooseDate();
                              },
                            ),
                            const SizedBox(height: 16),
                            DateOrTimeSection(
                              icon: Icons.access_time,
                              title: context.text.event_time,
                              info: _formatedTime ?? context.text.choose_time,
                              onTap: () {
                                _chooseTime();
                              },
                            ),
                            const SizedBox(height: 16),
                            Text(
                              context.text.location,
                              style: AppTextStyle.medium16,
                            ),
                            const SizedBox(height: 8),
                            CustomEventDetailsContainer(
                              icon: Icons.my_location_outlined,
                              text1: context.text.choose_event_location,
                              isButton: true,
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: ElevatedButton(
                                  onPressed: () {
                                    _addEvent(context);
                                  },
                                  child: Text(widget.editEvent == null ? context.text.add_event : context.text.edit_event)),
                            )
                          ]))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _chooseDate() async {
    var picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if(picked != null){
      setState(() {
      _selectedDate = picked;
      _formatedDate = DateFormat('dd/MM/yyyy').format(_selectedDate!);
    });
    }
  }

  void _chooseTime() async {
    var picked = await showTimePicker(
      context: context,
      initialTime:_selectedTime ?? TimeOfDay.now(),
    );
    if(picked != null){
      setState(() {
      _selectedTime = picked;
      _formatedTime = _selectedTime!.format(context);
    });
    }
  }

  Future<void> _addEvent(BuildContext context) async{
    if (_formKey.currentState!.validate()) {
      if(widget.editEvent != null){
        await FirestoreService.updateEvent(eventModel: EventModel(
          id: widget.editEvent!.id,
          image: _selectedImage,
          title: _titleController.text,
          description: _descriptionController.text,
          dateTime: _selectedDate,
          eventTime: _formatedTime!)).
        //   timeout(
        //     const Duration(milliseconds: 500),
        //     onTimeout: () {
        //       context.showSnackBar(context.text.event_modified_successfuly);
        //       Navigator.popUntil(context, ModalRoute.withName(AppRoutes.bottomNavBarScreen));
        //   },
        // );
        then((value) {
            context.showSnackBar(context.text.event_modified_successfuly);
              context.pushReplacementNamed(AppRoutes.bottomNavBarScreen);

          },);
      }else{
        await FirestoreService.addEventToFireStore(EventModel(
          id:'',
          image: _selectedImage,
          title: _titleController.text,
          description: _descriptionController.text,
          dateTime: _selectedDate,
          eventTime: _formatedTime!)).
          // timeout(
          //   const Duration(milliseconds: 500,),
          //   onTimeout: () {
          //     context.showSnackBar(context.text.event_added_successfuly);
          //     context.pushReplacementNamed(AppRoutes.bottomNavBarScreen);

          // },);
          then((value) {
            context.showSnackBar(context.text.event_added_successfuly);
              context.pushReplacementNamed(AppRoutes.bottomNavBarScreen);

          },);
      }

    }
  }
}
