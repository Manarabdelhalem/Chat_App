// import 'package:chat_app/models/registered_users.dart';
// import 'package:chat_app/screens/chat_screen.dart';
// import 'package:chat_app/screens/setting_screen.dart';
// import 'package:chat_app/screens/starred_messages_screen.dart';
// import 'package:chat_app/services/home_services.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class HomeScreen extends StatefulWidget {
//   HomeScreen({super.key, required this.user});

//   final User user;

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   late TextEditingController controller;
//   String searchQuery = '';
//   late final Stream<List<RegisteredUser>> userStream;
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     userStream = HomeServices.getUsers();
//     controller = TextEditingController();
//     controller.addListener(() {
//       setState(() {
//         searchQuery = controller.text.toLowerCase();
//       });
//     });
//   }

//   @override
//   void dispose() {
//     controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.user.email!.split("@").first),
//         actions: [
//           PopupMenuButton<String>(
//             onSelected: (value) {
//               if (value == "starred") {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => StarredMessagesScreen(),
//                   ),
//                 );
//               } else if (value == "settings") {
// SettingsScreen(onThemeChanged: onThemeChanged, isDarkMode: isDarkMode)

//               } else if (value == "Log Out") {
//                 HomeServices.logOut();
//               }
//             },
//             itemBuilder: (context) => [
//               PopupMenuItem(value: "starred", child: Text("Starred Messages")),
//               PopupMenuItem(value: "settings", child: Text("Settings")),
//               PopupMenuItem(value: "Log Out", child: Text("Log Out")),
//             ],
//           ),
//         ],
//       ),
//       body: StreamBuilder(
//         stream: userStream,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(child: Text("No users found"));
//           }

//           final users = snapshot.data!;
//           final filterUsers = searchQuery.isEmpty
//               ? users
//               : users.where((user) {
//                   final email = user.email.toLowerCase();
//                   return email.contains(searchQuery);
//                 }).toList();
//           return Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(13),
//                 child: TextFormField(
//                   controller: controller,
//                   decoration: InputDecoration(
//                     prefixIcon: Icon(Icons.search),
//                     hintText: "Search for ...",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: ListView.separated(
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       onTap: () => Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (builder) =>
//                               ChatScreen(user: filterUsers[index]),
//                         ),
//                       ),
//                       title: Text(filterUsers[index].email),
//                       subtitle: Text(filterUsers[index].id),
//                       leading: const CircleAvatar(child: Icon(Icons.person)),
//                     );
//                   },
//                   separatorBuilder: (context, index) => const Divider(),
//                   itemCount: filterUsers.length,
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:chat_app/models/registered_users.dart';
import 'package:chat_app/screens/chat_screen.dart';
import 'package:chat_app/screens/setting_screen.dart';
import 'package:chat_app/screens/starred_messages_screen.dart';
import 'package:chat_app/services/home_services.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.user,
    required this.onThemeChanged,
    required this.isDarkMode,
  });

  final User user;
  final Function(bool) onThemeChanged; // دالة لتغيير الثيم
  final bool isDarkMode; // الحالة الحالية للثيم

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController controller;
  String searchQuery = '';
  late final Stream<List<RegisteredUser>> userStream;

  @override
  void initState() {
    super.initState();
    userStream = HomeServices.getUsers();
    controller = TextEditingController();

    controller.addListener(() {
      setState(() {
        searchQuery = controller.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user.email!.split("@").first),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == "starred") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StarredMessagesScreen(),
                  ),
                );
              } else if (value == "settings") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SettingsScreen(
                      onThemeChanged: widget.onThemeChanged,
                      isDarkMode: widget.isDarkMode,
                    ),
                  ),
                );
              } else if (value == "Log Out") {
                HomeServices.logOut();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: "starred", child: Text("Starred Messages")),
              PopupMenuItem(value: "settings", child: Text("Settings")),
              PopupMenuItem(value: "Log Out", child: Text("Log Out")),
            ],
          ),
        ],
      ),
      body: StreamBuilder(
        stream: userStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No users found"));
          }

          final users = snapshot.data!;
          final filterUsers = searchQuery.isEmpty
              ? users
              : users.where((user) {
                  final email = user.email.toLowerCase();
                  return email.contains(searchQuery);
                }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(13),
                child: TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: "Search for ...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return ListTile(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (builder) =>
                              ChatScreen(user: filterUsers[index]),
                        ),
                      ),
                      title: Text(filterUsers[index].email.split("@").first),
                      //subtitle: Text(filterUsers[index].id),
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundImage: filterUsers[index].imageUrl != null
                            ? NetworkImage(filterUsers[index].imageUrl!)
                            : null,
                        child: filterUsers[index].imageUrl == null
                            ? Icon(Icons.person)
                            : null,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => const Divider(),
                  itemCount: filterUsers.length,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
