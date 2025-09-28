import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/screens/tabs/favorite/favorite_screen.dart';
import 'package:event_planning_app/screens/tabs/map/map_screen.dart';
import 'package:event_planning_app/screens/tabs/profile/profile_screen.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int _currentPage = 0;

  final List<IconData> selectedIcons = [
    Icons.home_rounded,
    Icons.location_on,
    Icons.favorite,
    Icons.person
  ];
  final List<IconData> unSelectedIcons = [
    Icons.home_outlined,
    Icons.location_on_outlined,
    Icons.favorite_outline_outlined,
    Icons.person,
    Icons.person_outline_rounded
  ];
  List<Widget> tabs = [const HomeScreen(),const MapScreen(),const FavoriteScreen(),const ProfileScreen()];
  
  
  @override
  Widget build(BuildContext context) {
    final List<String> labels = [
    context.text.home,
    context.text.map,
    context.text.love,
    context.text.profile
  ];
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(onPressed: (){
        context.pushNamed(AppRoutes.createEventScreen);
      },
      backgroundColor: AppColors.mainDarkColor,
      shape: const StadiumBorder(side: BorderSide(width: 4,color: AppColors.whiteColor)),
      child:const Icon(Icons.add,size: 30,color: AppColors.whiteColor,),),
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        backgroundColor: AppColors.mainDarkColor,
        itemCount: selectedIcons.length,
        tabBuilder: (index, isActive) {
          final icon = isActive ? selectedIcons[index]: unSelectedIcons[index];
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 24,
                color: AppColors.whiteColor,
              ),
              Text(
                labels[index],
                maxLines: 1,
                style: AppTextStyle.bold14,
              )
            ],
          );
        },
      activeIndex: _currentPage,
      gapLocation: GapLocation.center,
      notchSmoothness: NotchSmoothness.defaultEdge,
      onTap: (index) => setState(() => _currentPage = index),
      //other params
  ),
  body: tabs[_currentPage],
    );
  }
}