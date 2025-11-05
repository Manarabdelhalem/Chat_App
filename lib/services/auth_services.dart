import 'package:chat_app/models/registered_users.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  static final db = FirebaseFirestore.instance;
  static Future<void> saveUserToFirestore(RegisteredUser user) async {
    // final userDoc = db.collection("users").doc(user.id);
    // await userDoc.set(user.toMap());
    try {
      await db.collection("users").doc(user.id).set(user.toMap());
      print("Saved successfully");
    } catch (e) {
      print("Error writing to Firestore: $e");
    }
  }

  static String getCurrentUser() {
    return FirebaseAuth.instance.currentUser?.uid ?? '';
  }
}
