// import 'package:chat_app/models/message.dart';
// import 'package:chat_app/services/starred_services.dart';
// import 'package:chat_app/services/auth_services.dart'; // لو عندك AuthService بيرجع اليوزر
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class StarredMessagesScreen extends StatelessWidget {
//   const StarredMessagesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final currentUserId = AuthServices.getCurrentUser();

//     return Scaffold(
//       appBar: AppBar(title: Text("Starred Messages")),
//       body: StreamBuilder<List<Message>>(
//         stream: StarredServices.getStarredMessages(currentUserId),
//         builder: (BuildContext context, AsyncSnapshot<List<Message>> snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           }
//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(child: Text("No Starred Messages"));
//           }

//           final messages = snapshot.data!;

//           return ListView.builder(
//             padding: EdgeInsets.all(12),
//             itemCount: messages.length,
//             itemBuilder: (context, index) {
//               final message = messages[index];
//               return Card(
//                 elevation: 2,
//                 margin: EdgeInsets.symmetric(vertical: 6),
//                 child: ListTile(
//                   leading: Icon(Icons.star, color: Colors.amber),
//                   title: Text(message.text),
// subtitle: Text(
//   DateFormat(
//     'dd/MM/yyyy – hh:mm a',
//   ).format(DateTime.parse(message.timeStamp)),
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:chat_app/models/message.dart';
import 'package:chat_app/services/starred_services.dart';
import 'package:chat_app/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StarredMessagesScreen extends StatelessWidget {
  const StarredMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUserId = AuthServices.getCurrentUser();

    return Scaffold(
      appBar: AppBar(
        title: const Text("⭐ Starred Messages"),
        centerTitle: true,
        backgroundColor: Colors.teal.shade700,
        elevation: 2,
      ),
      body: StreamBuilder<List<Message>>(
        stream: StarredServices.getStarredMessages(currentUserId),
        builder: (BuildContext context, AsyncSnapshot<List<Message>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "No Starred Messages Yet ✨",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          final messages = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final message = messages[index];

              return Align(
                alignment: message.senderId == currentUserId
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Card(
                  color: message.senderId == currentUserId
                      ? Colors.teal.shade100
                      : Colors.grey.shade200,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 14,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // نص الرسالة
                        if (message.text.isNotEmpty)
                          Text(
                            message.text,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),

                        const SizedBox(height: 6),

                        // الوقت والأيقونة
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat(
                                'dd/MM/yyyy • hh:mm a',
                              ).format(DateTime.parse(message.timeStamp)),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
