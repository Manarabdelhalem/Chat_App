// import 'dart:io' show File; // للموبايل فقط
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/foundation.dart'
//     show kIsWeb; // 👈 نستخدمها لمعرفة إذا كنا على الويب
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'home_screen.dart';

// class UploadImageScreen extends StatefulWidget {
//   final String userId;
//   const UploadImageScreen({super.key, required this.userId});

//   @override
//   State<UploadImageScreen> createState() => _UploadImageScreenState();
// }

// class _UploadImageScreenState extends State<UploadImageScreen> {
//   XFile? _imageFile;
//   bool _isLoading = false;

//   Future<void> pickImage() async {
//     final picker = ImagePicker();
//     final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() {
//         _imageFile = picked;
//       });
//     }
//   }

//   Future<void> uploadImage() async {
//     if (_imageFile == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please choose an image first")),
//       );
//       return;
//     }

//     setState(() => _isLoading = true);
//     final supabase = Supabase.instance.client;

//     final fileName =
//         "${widget.userId}_${DateTime.now().millisecondsSinceEpoch}.png";
//     final filePath = "user_images/$fileName";

//     try {
//       String publicUrl;

//       // 👇 لو التطبيق على الويب
//       if (kIsWeb) {
//         final bytes = await _imageFile!.readAsBytes();
//         await supabase.storage.from('image').uploadBinary(filePath, bytes);
//       } else {
//         // 👇 لو على الموبايل (Android/iOS)
//         final file = File(_imageFile!.path);
//         await supabase.storage.from('image').upload(filePath, file);
//       }

//       publicUrl = supabase.storage.from('image').getPublicUrl(filePath);

//       // await FirebaseFirestore.instance
//       //     .collection('RegisteredUser')
//       //     .doc(widget.userId)
//       //     .update({'imageUrl': publicUrl});
//       await FirebaseFirestore.instance
//           .collection('RegisteredUser')
//           .doc(widget.userId)
//           .set({'imageUrl': publicUrl}, SetOptions(merge: true));

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("✅ Image uploaded successfully")),
//       );

//       final user = FirebaseAuth.instance.currentUser!;
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => HomeScreen(
//             user: user,
//             onThemeChanged: (bool _) {},
//             isDarkMode: false,
//           ),
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("❌ Error uploading image: $e")));
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final imageWidget = _imageFile != null
//         ? (kIsWeb
//               ? Image.network(_imageFile!.path, width: 120, height: 120)
//               : CircleAvatar(
//                   radius: 60,
//                   backgroundImage: FileImage(File(_imageFile!.path)),
//                 ))
//         : const CircleAvatar(radius: 60, child: Icon(Icons.person, size: 60));

//     return Scaffold(
//       appBar: AppBar(title: const Text("Upload your profile picture")),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               imageWidget,
//               const SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: pickImage,
//                 icon: const Icon(Icons.photo),
//                 label: const Text("Choose Image"),
//               ),
//               const SizedBox(height: 10),
//               ElevatedButton.icon(
//                 onPressed: _isLoading ? null : uploadImage,
//                 icon: const Icon(Icons.cloud_upload),
//                 label: _isLoading
//                     ? const Text("Uploading...")
//                     : const Text("Upload & Continue"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:io' show File; // للموبايل فقط
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb; // 👈 نستخدمها لمعرفة إذا كنا على الويب
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_screen.dart';

class UploadImageScreen extends StatefulWidget {
  final String userId;
  const UploadImageScreen({super.key, required this.userId});

  @override
  State<UploadImageScreen> createState() => _UploadImageScreenState();
}

class _UploadImageScreenState extends State<UploadImageScreen> {
  XFile? _imageFile;
  bool _isLoading = false;

  // 🖼️ لاختيار الصورة
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = picked;
      });
    }
  }

  // ☁️ لرفع الصورة وتخزين الرابط في Firestore
  Future<void> uploadImage() async {
    if (_imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please choose an image first")),
      );
      return;
    }

    setState(() => _isLoading = true);
    final supabase = Supabase.instance.client;

    final fileName =
        "${widget.userId}_${DateTime.now().millisecondsSinceEpoch}.png";
    final filePath = "new_folder/$fileName";

    try {
      // ✅ تحميل الصورة على Supabase
      if (kIsWeb) {
        final bytes = await _imageFile!.readAsBytes();
        await supabase.storage.from('image').uploadBinary(filePath, bytes);
      } else {
        final file = File(_imageFile!.path);
        await supabase.storage.from('image').upload(filePath, file);
      }

      // ✅ الحصول على رابط الصورة العام (كـ نص صريح)
      final publicUrl = supabase.storage
          .from('image')
          .getPublicUrl(filePath)
          .toString();
      print("✅ Image public URL: $publicUrl");

      // ✅ تخزين الرابط داخل Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .set({'imageUrl': publicUrl}, SetOptions(merge: true));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Image uploaded successfully")),
      );

      // ✅ الانتقال إلى HomeScreen بعد الرفع
      final user = FirebaseAuth.instance.currentUser!;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            user: user,
            onThemeChanged: (bool _) {},
            isDarkMode: false,
          ),
        ),
      );
    } catch (e) {
      print("❌ Error uploading image: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Error uploading image: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageWidget = _imageFile != null
        ? (kIsWeb
              ? Image.network(_imageFile!.path, width: 120, height: 120)
              : CircleAvatar(
                  radius: 60,
                  backgroundImage: FileImage(File(_imageFile!.path)),
                ))
        : const CircleAvatar(radius: 60, child: Icon(Icons.person, size: 60));

    return Scaffold(
      appBar: AppBar(title: const Text("Upload your profile picture")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              imageWidget,
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: pickImage,
                icon: const Icon(Icons.photo),
                label: const Text("Choose Image"),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : uploadImage,
                icon: const Icon(Icons.cloud_upload),
                label: _isLoading
                    ? const Text("Uploading...")
                    : const Text("Upload & Continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
