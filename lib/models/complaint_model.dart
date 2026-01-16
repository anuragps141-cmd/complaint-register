import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String id;
  final String senderId;
  final String senderName;
  final String message;
  final DateTime timestamp;

  Message({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.message,
    required this.timestamp,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] ?? '',
      senderId: json['senderId'] ?? '',
      senderName: json['senderName'] ?? '',
      message: json['message'] ?? '',
      timestamp: _parseDateTime(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'senderName': senderName,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp), // Save as Timestamp
    };
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.parse(value);
    return DateTime.now();
  }
}

class ComplaintModel {
  final String id;
  final String employeeId;
  final String title;
  final String category;
  final String description;
  final String? imageUrl;
  final String status; // 'Pending', 'In Progress', 'Resolved'
  final DateTime createdAt; // Changed from Timestamp to DateTime
  final DateTime? dateResolved;
  final List<Message> messages;

  ComplaintModel({
    required this.id,
    required this.employeeId,
    required this.title,
    required this.category,
    required this.description,
    this.imageUrl,
    required this.status,
    required this.createdAt,
    this.dateResolved,
    this.messages = const [],
  });

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      id: json['id'] ?? '',
      employeeId: json['employeeId'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'],
      status: json['status'] ?? 'Pending',
      createdAt: _parseDateTime(json['createdAt']),
      dateResolved: json['dateResolved'] != null
          ? _parseDateTime(json['dateResolved'])
          : null,
      messages:
          (json['messages'] as List<dynamic>?)
              ?.map((e) => Message.fromJson(e))
              .toList() ??
          [],
    );
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.parse(value);
    return DateTime.now();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employeeId': employeeId,
      'title': title,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'dateResolved': dateResolved != null
          ? Timestamp.fromDate(dateResolved!)
          : null,
      'messages': messages.map((e) => e.toJson()).toList(),
    };
  }

  ComplaintModel copyWith({
    String? id,
    String? employeeId,
    String? title,
    String? category,
    String? description,
    String? imageUrl,
    String? status,
    DateTime? createdAt,
    DateTime? dateResolved,
    List<Message>? messages,
  }) {
    return ComplaintModel(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      dateResolved: dateResolved ?? this.dateResolved,
      messages: messages ?? this.messages,
    );
  }
}
