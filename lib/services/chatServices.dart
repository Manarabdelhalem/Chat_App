// import 'package:chat_app/models/message.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class Chatservices {
// static final db = FirebaseFirestore.instance;
// static Future<void> sendMessage(Message message) async {
//   final messageDoc = db.collection("messages").doc();
//   message.id = messageDoc.id;
//   await messageDoc.set(message.toMap());
// }

//   // static Stream<List<Message>> getAllMessages({
//   //   required String senderId,
//   //   required String receiverId,
//   // }) {
//   //   final messegeStream = db
//   //       .collection("messages")
//   //       .where("receiverId", isEqualTo: receiverId)
//   //       .where("senderId", isEqualTo: senderId)
//   //       .snapshots();
//   //   return messegeStream.map((cSnapshot) {
//   //     final messageDoc = cSnapshot.docs;
//   //     return messageDoc.map((dSnapshot) {
//   //       return Message.fromMap(dSnapshot.data());
//   //     }).toList();
//   //   });
//   // }

//   static Stream<List<Message>> getAllMessages({
//     required String senderId,
//     required String receiverId,
//   }) {
//     final sentMessages = db
//         .collection("messages")
//         .where("senderId", isEqualTo: senderId)
//         .where("receiverId", isEqualTo: receiverId);

//     final receivedMessages = db
//         .collection("messages")
//         .where("senderId", isEqualTo: receiverId)
//         .where("receiverId", isEqualTo: senderId);

//     return sentMessages.snapshots().asyncMap((sentSnap) async {
//       final receivedSnap = await receivedMessages.get();
//       final allDocs = [...sentSnap.docs, ...receivedSnap.docs];

//       allDocs.sort(
//         (a, b) =>
//             (a['timeStamp'] as String).compareTo(b['timeStamp'] as String),
//       );

//       return allDocs.map((doc) => Message.fromMap(doc.data())).toList();
//     });
//   }
// }

import 'package:chat_app/models/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rxdart/rxdart.dart';

class Chatservices {
  static final db = FirebaseFirestore.instance;

  static Stream<List<Message>> getAllMessages({
    required String senderId,
    required String receiverId,
  }) {
    final sentMessagesStream = db
        .collection("messages")
        .where("senderId", isEqualTo: senderId)
        .where("receiverId", isEqualTo: receiverId)
        .snapshots();

    final receivedMessagesStream = db
        .collection("messages")
        .where("senderId", isEqualTo: receiverId)
        .where("receiverId", isEqualTo: senderId)
        .snapshots();

    return Rx.combineLatest2(sentMessagesStream, receivedMessagesStream, (
      QuerySnapshot sentSnap,
      QuerySnapshot receivedSnap,
    ) {
      final allDocs = [...sentSnap.docs, ...receivedSnap.docs];

      final messages = allDocs
          .map((doc) => Message.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

    
      messages.sort((a, b) => a.timeStamp.compareTo(b.timeStamp));

      return messages;
    });
  }

  static Future<void> sendMessage(Message message) async {
    final messageDoc = db.collection("messages").doc();
    message.id = messageDoc.id;
    await messageDoc.set(message.toMap());
  }
}
