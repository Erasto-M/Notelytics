import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String? fullName;
  final String? phoneNumber;
  final String? avatarUrl;
  final String? gender;
  final DateTime? birthday;
  final String? bio;
  final String? address;
  final String? country;
  final DateTime createdAt;
  final DateTime? updatedAt;

  // Add more fields if needed
  final bool emailVerified;
  final bool isActive;

  UserModel({
    required this.uid,
    required this.email,
    required this.createdAt,
    this.fullName,
    this.phoneNumber,
    this.avatarUrl,
    this.gender,
    this.birthday,
    this.bio,
    this.address,
    this.country,
    this.updatedAt,
    this.emailVerified = false,
    this.isActive = true,
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String documentId) {
    return UserModel(
      uid: documentId,
      email: data['email'] ?? '',
      fullName: data['fullName'],
      phoneNumber: data['phoneNumber'],
      avatarUrl: data['avatarUrl'],
      gender: data['gender'],
      bio: data['bio'],
      address: data['address'],
      country: data['country'],
      birthday: data['birthday'] != null
          ? (data['birthday'] as Timestamp).toDate()
          : null,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : null,
      emailVerified: data['emailVerified'] ?? false,
      isActive: data['isActive'] ?? true,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'avatarUrl': avatarUrl,
      'gender': gender,
      'bio': bio,
      'address': address,
      'country': country,
      'birthday': birthday != null ? Timestamp.fromDate(birthday!) : null,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'emailVerified': emailVerified,
      'isActive': isActive,
    };
  }


  UserModel copyWith({
    String? fullName,
    String? phoneNumber,
    String? avatarUrl,
    String? gender,
    DateTime? birthday,
    String? bio,
    String? address,
    String? country,
    DateTime? updatedAt,
    bool? emailVerified,
    bool? isActive,
  }) {
    return UserModel(
      uid: uid,
      email: email,
      createdAt: createdAt,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      gender: gender ?? this.gender,
      birthday: birthday ?? this.birthday,
      bio: bio ?? this.bio,
      address: address ?? this.address,
      country: country ?? this.country,
      updatedAt: updatedAt ?? DateTime.now(),
      emailVerified: emailVerified ?? this.emailVerified,
      isActive: isActive ?? this.isActive,
    );
  }
}
