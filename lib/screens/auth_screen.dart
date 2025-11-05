// // import 'package:chat_app/models/registered_users.dart';
// // import 'package:chat_app/screens/home_screen.dart';
// // import 'package:chat_app/services/auth_services.dart';
// // import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
// // import 'package:firebase_ui_auth/firebase_ui_auth.dart';
// // import 'package:flutter/material.dart';

// // class AuthScreen extends StatelessWidget {
// //   const AuthScreen({super.key, this.onThemeChanged, this.isDarkMode});
// //   final Function(bool)? onThemeChanged;
// //   final bool? isDarkMode;
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: StreamBuilder(
// //         stream: FirebaseAuth.instance.authStateChanges(),
// //         builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
// //           if (snapshot.hasData) {
// //             return HomeScreen(
// //               user: snapshot.data,
// //               onThemeChanged: onThemeChanged!,
// //               isDarkMode: isDarkMode!,
// //             );
// //           }
// //           return SignInScreen(
// //             providers: [EmailAuthProvider()],
// //             actions: [
// //               AuthStateChangeAction<UserCreated>((context, State) async {
// //                 final user = FirebaseAuth.instance.currentUser;
// //                 if (user != null) {
// //                   final registeredUser = RegisteredUser(
// //                     id: user.uid,
// //                     email: user.email!,
// //                   );
// //                   await AuthServices.saveUserToFirestore(registeredUser);
// //                 }
// //               }),
// //             ],
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

// import 'package:chat_app/models/registered_users.dart';
// import 'package:chat_app/screens/home_screen.dart';
// import 'package:chat_app/screens/upload_image.dart';

// import 'package:chat_app/services/auth_services.dart';
// import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
// import 'package:firebase_ui_auth/firebase_ui_auth.dart';
// import 'package:flutter/material.dart';

// class AuthScreen extends StatelessWidget {
//   const AuthScreen({super.key, this.onThemeChanged, this.isDarkMode});

//   final Function(bool)? onThemeChanged;
//   final bool? isDarkMode;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: StreamBuilder(
//         stream: FirebaseAuth.instance.authStateChanges(),
//         builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
//           if (snapshot.hasData) {
//             return HomeScreen(
//               user: snapshot.data!,
//               onThemeChanged: onThemeChanged!,
//               isDarkMode: isDarkMode!,
//             );
//           }

//           return SignInScreen(
//             providers: [EmailAuthProvider()],
//             actions: [
//               AuthStateChangeAction<UserCreated>((context, state) async {
//                 final user = FirebaseAuth.instance.currentUser;
//                 if (user != null) {
//                   // أنشئي المستخدم في Firestore بدون الصورة
//                   final registeredUser = RegisteredUser(
//                     id: user.uid,
//                     email: user.email!,
//                   );
//                   await AuthServices.saveUserToFirestore(registeredUser);

//                   // بعد التسجيل الناجح → نروح لصفحة رفع الصورة
//                   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => UploadImageScreen(userId: user.uid),
//                       ),
//                     );
//                   });
//                 }
//               }),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:chat_app/models/registered_users.dart';
import 'package:chat_app/screens/home_screen.dart';
import 'package:chat_app/screens/upload_image.dart';

import 'package:chat_app/services/auth_services.dart';
import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.onThemeChanged, this.isDarkMode});
  final Function(bool)? onThemeChanged;
  final bool? isDarkMode;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isNewUser = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.hasData) {
            final user = FirebaseAuth.instance.currentUser;

            if (isNewUser && user != null) {
              // بعد التسجيل أول مرة → روح لرفع الصورة
              return UploadImageScreen(userId: user.uid);
            }

            return HomeScreen(
              user: snapshot.data,
              onThemeChanged: widget.onThemeChanged!,
              isDarkMode: widget.isDarkMode!,
            );
          }

          return SignInScreen(
            providers: [EmailAuthProvider()],
            actions: [
              AuthStateChangeAction<UserCreated>((context, state) async {
                final user = FirebaseAuth.instance.currentUser;
                if (user != null) {
                  final registeredUser = RegisteredUser(
                    id: user.uid,
                    email: user.email!,
                  );
                  await AuthServices.saveUserToFirestore(registeredUser);

                  setState(() {
                    isNewUser = true;
                  });
                }
              }),
            ],
          );
        },
      ),
    );
  }
}
