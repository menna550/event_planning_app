class EventModel {
  static const String collectionName = 'Events';
  String? id;
  String image;
  String title;
  String description;
  DateTime? dateTime;
  String eventTime;
  bool isFavorite ;
  EventModel({ 
  required  this.id,
  required this.image,
  required this.title,
  required this.description,
  required this.dateTime,
  required this.eventTime,
  this.isFavorite = false,
  });
  //todo:json => object
  //the data i receive will be in jason so i call the constructor and fill each object with that data value by its key
  EventModel.fromJson(Map<String,dynamic> data):this(
    id: data['id'],
    title: data['title'],
    description: data['description'],
    image: data['image'],
    dateTime: DateTime.fromMillisecondsSinceEpoch(data['dateTime']),
    eventTime: data['eventTime'],
    isFavorite: data['isFavorite']
    );
  //todo:object => json
  Map<String,dynamic> toJson(){
    return{
      'id' : id,
      'title' : title,
      'description' : description,
      'image' : image,
      'dateTime' : dateTime!.millisecondsSinceEpoch,//turn date to int
      'eventTime' : eventTime,
      'isFavorite' : isFavorite,
    };
  }

}