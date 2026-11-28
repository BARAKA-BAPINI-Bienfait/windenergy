import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:windenergy/features/data/services/firebase/models/position_firebase_model.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';

class TurbineFirebaseModel extends Turbine {
  const TurbineFirebaseModel({
    super.id,
    super.serialNumber,
    super.customName,
    super.position,
    super.status,
    super.createdAt,
  });

  factory TurbineFirebaseModel.fromMap({
    required int id,
    required Map<String, dynamic> map,
  }) {
    final lastSeenAt = (map['lastSeenAt'] as Timestamp?)?.toDate();
    final seenRecently =
        lastSeenAt != null &&
        DateTime.now().difference(lastSeenAt).inSeconds < 30;

    return TurbineFirebaseModel(
      id: id,
      serialNumber: map['serialNumber'] as String? ?? '',
      customName: map['customName'] as String? ?? '',
      position: PositionFirebaseModel.fromMap(map: map),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      status: seenRecently ? TurbineStatus.active : TurbineStatus.inactive,
    );
  }
}
