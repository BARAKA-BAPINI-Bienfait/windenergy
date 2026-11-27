import 'package:windenergy/features/domain/entities/pairing_code.dart';

class PairingCodeSupabaseModel extends PairingCode {
  PairingCodeSupabaseModel({
    super.turbinId,
    super.codeHash,
    super.createdAt,
    super.expiresAt,
    super.status,
    super.validatedAt,
  });

  factory PairingCodeSupabaseModel.fromMap({
    required Map<String, dynamic> map,
  }) {
    final pairingCode = PairingCodeSupabaseModel(
      turbinId: map["turbine_id"] as int,
      codeHash: map["code_hash"],
      createdAt: DateTime.parse(map["created_at"]),
      expiresAt: DateTime.parse(map["expires_at"]),
      status: map["status"] == "valid"
          ? PairingStatus.valid
          : PairingStatus.invalid,
      validatedAt: DateTime.parse(map["validated_at"]),
    );
    return pairingCode;
  }
}
