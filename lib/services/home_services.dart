import 'package:chat_app/models/registered_users.dart';
import 'package:chat_app/services/auth_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeServices {
  static final db = FirebaseFirestore.instance;
  static Stream<List<RegisteredUser>> getUsers() {
    final stream = db
        .collection("users")
        .where("id", isNotEqualTo: AuthServices.getCurrentUser())
        .snapshots();

    return stream.map((cSnapshot) {
      return cSnapshot.docs.map((doc) {
        return RegisteredUser.fromMap(doc.data());
      }).toList();
    });
  }

  static Future<void> logOut() async {
    await FirebaseAuth.instance.signOut();
    // print("DEBUG: User saved to Firestore!");
  }
}
