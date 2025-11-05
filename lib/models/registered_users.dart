// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class RegisteredUser {
  String email;
  String id;
  String? imageUrl;

  RegisteredUser({required this.id, required this.email, this.imageUrl});

  Map<String, dynamic> toMap() {
    return {'email': email, 'id': id, 'imageUrl': imageUrl};
  }

  factory RegisteredUser.fromMap(Map<String, dynamic> map) {
    return RegisteredUser(
      email: map['email'] ?? '',
      id: map['id'] ?? '',
      imageUrl: map['imageUrl'],
    );
  }

  String toJson() => json.encode(toMap());

  factory RegisteredUser.fromJson(String source) =>
      RegisteredUser.fromMap(json.decode(source));
}
