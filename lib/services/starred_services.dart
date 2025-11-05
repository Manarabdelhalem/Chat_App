import 'package:chat_app/models/message.dart';
import 'package:chat_app/screens/starred_messages_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StarredServices {
  static final db = FirebaseFirestore.instance;
  static Stream<List<Message>> getStarredMessages(String userId) {
    return db
        .collection("messages")
        .where("isStarred", isEqualTo: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Message.fromMap(doc.data())).toList(),
        );
  }

  static Future<void> toggleStar(Message message) async {
    if (message.id == null) return;

    await db.collection("messages").doc(message.id).update({
      "isStarred": !message.isStarred,
    });
  }
}
