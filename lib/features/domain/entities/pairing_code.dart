import 'package:equatable/equatable.dart';

enum PairingStatus { valid, invalid }

class PairingCode extends Equatable {
  final String userId;
  final int turbinId;

  final String codeHash;
  final PairingStatus status;
  final DateTime? expiresAt;
  final DateTime? createdAt;
  final DateTime? validatedAt;

  const PairingCode({
    this.userId = "",
    this.turbinId = 0,
    this.codeHash = "",
    this.status = PairingStatus.invalid,
    this.expiresAt,
    this.createdAt,
    this.validatedAt,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [userId, turbinId, codeHash, createdAt];
}
