import 'package:event_planning_app/core/imports.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  List<EventModel> eventsList = [];
  @override
  void initState() {
    super.initState();
    _getAllEvents();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
                backgroundColor: Colors.transparent,
                expandedHeight: context.height * 0.22,
                pinned: true,
                floating: true,
                flexibleSpace: buildSliverAppBar(context)),
            CustomListOfEvents(eventsList: eventsList)
          ],
        ),
      ),
    );
  }

  FlexibleSpaceBar buildSliverAppBar(BuildContext context,) {
    return FlexibleSpaceBar(
      background: Container(
        padding: const EdgeInsets.only(bottom: 16),
        decoration: const BoxDecoration(
            color: AppColors.mainDarkColor,
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24))),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.text.welcome,
                        style: AppTextStyle.regular14,
                      ),
                      Text(
                        UserDM.currentUser?.name ??'',
                        style: AppTextStyle.bold24,
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              color: AppColors.whiteColor),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            'Cairo , Egypt',
                            style: AppTextStyle.medium14,
                          ),
                        ],
                      )
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.wb_sunny_outlined,
                            color: AppColors.whiteColor,
                          )),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text(context.text.en,
                            style: AppTextStyle.bold14
                                .copyWith(color: Colors.black)),
                      )
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              margin: const EdgeInsets.only(left: 16),
              height: context.height * 0.05,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: AppConstants.eventIcons.length,
                  itemBuilder: (context, index) {
                    return EventCatecoryItem(
                      listCategoryName: AppConstants.getCategoryNameList(context),
                      listCategoryIcon: AppConstants.categoryIcons,
                      selectedIndex: _selectedIndex,
                      index: index,
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
  void _getAllEvents()async{
    QuerySnapshot<EventModel> querySnapshot =await FirestoreService.getEventCollection().orderBy('dateTime').get();
    setState(() {
      eventsList = querySnapshot.docs.map((doc) {
      return doc.data();
    },).toList();
    });
  }
}
