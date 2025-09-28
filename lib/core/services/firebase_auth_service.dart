import 'package:event_planning_app/core/imports.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthentication {
  //SignIn with email and password
  static Future<void> signupWithEmailAndPassword(
    String name,
    String emailAddress,
    String password,
    BuildContext context,
    String screen,
  ) async {
    /*
    show loading
    add user to firebase auth
    add him to fireStore with credential.id
     */
    context.showLoading();
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );

      UserDM.currentUser =
          UserDM(name: name, email: emailAddress, id: credential.user!.uid);
      await FirestoreService.addUserToFireStore(UserDM.currentUser!);

      context.pushReplacementNamed(screen);
      context.showSnackBar("Your account has been created");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        context.showSnackBar('The password provided is too weak.',
            isError: true);
      } else if (e.code == 'email-already-in-use') {
        context.showSnackBar('The account already exists for that email.',
            isError: true);
      }
    } catch (e) {
      context.showSnackBar(e.toString(), isError: true);
    }
  }

  static Future<void> signinWithEmailAndPassword(String emailAddress,
      String password, BuildContext context, String screen) async {
    /*
    show loading
    check user from firebase auth
    check him from fireStore with credential.id
     */
    context.showLoading();
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: emailAddress, password: password);
      UserDM.currentUser =
          await FirestoreService.getUserFromFireStore(credential.user!.uid);
      context.pushReplacementNamed(screen);
      context.showSnackBar("Login Successfully");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        context.showSnackBar('No user found for that email.', isError: true);
      } else if (e.code == 'wrong-password') {
        context.showSnackBar('Wrong password provided for that user.',
            isError: true);
      } else {
        context.showSnackBar(e.code, isError: true);
      }
    }
  }

  static Future<void> changePassword(
      String emailAddress, BuildContext context, String screen) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: emailAddress);
      context.pushReplacementNamed(screen);
      context.showSnackBar("Check your email");
    } catch (e) {
      context.showSnackBar('$e', isError: true);
    }
  }

  static Future<void> signOut(BuildContext context, String screen) async {
    try {
      // تسجيل الخروج من Firebase
      await FirebaseAuth.instance.signOut();

      // محاولة تسجيل الخروج من Google (لن تؤثر إذا لم يكن المستخدم مسجلاً)
      try {
        await googleSignIn.signOut();
        await googleSignIn.disconnect();
      } catch (e) {
        print('Google signout error (can be ignored): $e');
      }
      // مسح بيانات المستخدم الحالي
      UserDM.currentUser = null;
      
      Navigator.of(context)
          .pushNamedAndRemoveUntil(screen, (Route<dynamic> route) => false);
      context.showSnackBar('Signed Out Successfully');
    } catch (e) {
      context.showSnackBar('Error: ${e.toString()}', isError: true);
    }
  }

  //SignIn with Google
  static final GoogleSignIn googleSignIn = GoogleSignIn.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<UserDM?> signInWithGoogle(BuildContext context,
      {required String page}) async {
    context.showLoading();
    try {
      //make await on initialize and 3 variables GoogleSignInAccount \ GoogleSignInAuth.. \GoogleAuthProvider.credential \ useecredential
      await googleSignIn.initialize();
      final GoogleSignInAccount? googleUser = await googleSignIn.authenticate();
      if (googleUser == null) {
        context.hideLoading();
        return null;
      }
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final credential =
          GoogleAuthProvider.credential(idToken: googleAuth.idToken);
      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      final User? firebaseUser = userCredential.user;
      if (firebaseUser != null) {
        UserDM newUser = UserDM(
            name: firebaseUser.displayName ?? 'unknown',
            email: firebaseUser.email ?? '',
            id: firebaseUser.uid,
            imageUrl: firebaseUser.photoURL);
        await FirestoreService.addUserToFireStore(newUser);
        UserDM.currentUser = newUser;

        context.hideLoading();
        context.pushReplacementNamed(page);
        context.showSnackBar("Google Sign-In Successfully");

        return newUser;
      }
      context.hideLoading();

      return null;
    } catch (e) {
      context.hideLoading();
      print('Error while SignIn with Google : ${e.toString()}');
      return null;
    }
  }
}
