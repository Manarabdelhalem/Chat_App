import 'dart:convert';

class Message {
  String? id;
  String senderId;
  String receiverId;
  String text;
  String timeStamp;
  bool isStarred;
  Message({
    this.id,
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.timeStamp,
    this.isStarred = false,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'text': text,
      'timeStamp': timeStamp,
      'isStarred': isStarred,
    };
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      id: map['id'] as String,
      senderId: map['senderId'] as String,
      receiverId: map['receiverId'] as String,
      text: map['text'] as String,
      timeStamp: map['timeStamp'] as String,
      isStarred: map['isStarred'] ?? false,
    );
  }
}
