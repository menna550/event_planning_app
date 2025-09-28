import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/models/user_model.dart';

class FirestoreService {
  static CollectionReference<EventModel> getEventCollection() {
    return FirebaseFirestore.instance
        .collection(EventModel.collectionName)
        .withConverter<EventModel>(
            fromFirestore: (snapshot, _) =>
                EventModel.fromJson(snapshot.data()!),
            toFirestore: (object, _) => object.toJson());
  }

  static Future<void> addEventToFireStore(EventModel event) {
    final DocumentReference<EventModel> docRef = getEventCollection().doc();
    event.id = docRef.id; //the auto id
    return docRef.set(event);
  }

  static Future<void> updateEvent({ required EventModel eventModel})async{
    var eventUpdated = await getEventCollection().doc(eventModel.id).update(eventModel.toJson());
    return eventUpdated;
  }

  static Future<void> deleteEvent({required EventModel eventModel}){
    var docRef =getEventCollection().doc(eventModel.id).delete();
    return docRef;
  }

  //_______
  static CollectionReference<UserDM> _getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(UserDM.collectionName)
        .withConverter<UserDM>(
            fromFirestore: (snapshot, _) => UserDM.fromJson(snapshot.data()!),
            toFirestore: (model, _) => model.toJson());
  }

  static Future<void> addUserToFireStore(UserDM user) async {
    //انا بعمل دوك فاضيه جديده اقدر اوصلها عن طريق ال user id
    DocumentReference<UserDM> userDoc = _getUsersCollection().doc(user.id);
    userDoc.set(user);
  }

  static Future<UserDM?> getUserFromFireStore(String userId) async {
    try {
      DocumentSnapshot<UserDM> getUserDoc = await _getUsersCollection().doc(userId).get();
      if (!getUserDoc.exists) return null;
      return getUserDoc.data();
    }catch (e) {
      print(e);
      return null;
    }
  }
}

/*
Future<UserDM> getUserFromFireStore(String userId) async{
    DocumentSnapshot<UserDM> getUserDoc = await _getUsersCollection().doc(userId).get();
    Map data = getUserDoc.data() as Map;
    var user = UserDM(name: data['name'], email: data['email'], id: data['id']);
    return user;

  }
  // or 
  دا الافضل والافضل كمان انى اتحقق من النال سيفتى فيها زى ما هيحصل فوق 
  Future<UserDM?> getUserFromFireStore(String userId) async{
    DocumentSnapshot<UserDM> getUserDoc = await _getUsersCollection().doc(userId).get();
    var myUser = getUserDoc.data();
    return myUser;

  }
 */
