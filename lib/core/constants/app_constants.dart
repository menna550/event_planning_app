import 'package:event_planning_app/core/imports.dart';

class AppConstants {
  static List<String> getEventsNameList (BuildContext context){
    return [
      context.text.bookClub,
      context.text.sport,
      context.text.birthday,
      context.text.meeting,
      context.text.gaming,
      context.text.workshop,
      context.text.exhibition,
      context.text.holiday,
      context.text.eating,
    ];
  }
  static List<String> getCategoryNameList (BuildContext context){
    return [
      context.text.all,
      context.text.bookClub,
      context.text.sport,
      context.text.birthday,
      context.text.meeting,
      context.text.gaming,
      context.text.workshop,
      context.text.exhibition,
      context.text.holiday,
      context.text.eating,
    ];
  }
  static List<String> eventImagesName = [
    AppImages.bookClub,
    AppImages.sport,
    AppImages.birthday,
    AppImages.meeting,
    AppImages.gaming,
    AppImages.workshop,
    AppImages.exhibition,
    AppImages.holiday,
    AppImages.eating,
  ];
  
  static const List<IconData> eventIcons = [
    Icons.menu_book,
    Icons.bike_scooter,
    Icons.cake_rounded,
    Icons.group,
    Icons.sports_esports,
    Icons.build,
    Icons.art_track,
    Icons.beach_access,
    Icons.restaurant,
  ];
  static const List<IconData> categoryIcons = [
    Icons.menu,
    Icons.menu_book,
    Icons.bike_scooter,
    Icons.cake_rounded,
    Icons.group,
    Icons.sports_esports,
    Icons.build,
    Icons.art_track,
    Icons.beach_access,
    Icons.restaurant,
  ];
}

