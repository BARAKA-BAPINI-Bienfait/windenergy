import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:windenergy/features/domain/entities/pairing_code.dart';

class PairingCodeFirebaseModel extends PairingCode {
  const PairingCodeFirebaseModel({
    super.turbinId,
    super.codeHash,
    super.status,
    super.expiresAt,
    super.createdAt,
    super.validatedAt,
  });

  factory PairingCodeFirebaseModel.fromMap({
    required int turbineId,
    required Map<String, dynamic> map,
  }) {
    final expiresAt = (map['expiresAt'] as Timestamp?)?.toDate();
    final validatedAt = (map['validatedAt'] as Timestamp?)?.toDate();

    final isValid =
        validatedAt == null &&
        expiresAt != null &&
        expiresAt.isAfter(DateTime.now());

    return PairingCodeFirebaseModel(
      turbinId: turbineId,
      codeHash: map['codeHash'] as String? ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      expiresAt: expiresAt,
      validatedAt: validatedAt,
      status: isValid ? PairingStatus.valid : PairingStatus.invalid,
    );
  }
}
