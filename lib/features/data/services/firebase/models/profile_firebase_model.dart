import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:windenergy/features/domain/entities/profile.dart';

class ProfileFirebaseModel extends Profile {
  const ProfileFirebaseModel({
    super.id,
    super.email,
    super.fullName,
    super.createdAT,
  });

  factory ProfileFirebaseModel.fromMap({
    required String id,
    required Map<String, dynamic> map,
  }) {
    return ProfileFirebaseModel(
      id: id,
      email: map['email'] as String? ?? '',
      fullName: map['fullName'] as String? ?? '',
      createdAT: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}
