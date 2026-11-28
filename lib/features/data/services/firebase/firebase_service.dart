import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:windenergy/features/data/services/db_service.dart';
import 'package:windenergy/features/data/services/firebase/models/pairing_code_firebase_model.dart';
import 'package:windenergy/features/data/services/firebase/models/profile_firebase_model.dart';
import 'package:windenergy/features/data/services/firebase/models/turbine_firebase_model.dart';
import 'package:windenergy/features/domain/entities/pairing_code.dart';
import 'package:windenergy/features/domain/entities/position.dart';
import 'package:windenergy/features/domain/entities/profile.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/utils/exceptions.dart';
import 'package:windenergy/utils/result.dart';

class FirebaseService extends DbService {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  FirebaseService({required this.firebaseAuth, required this.firestore});

  CollectionReference<Map<String, dynamic>> get _profiles =>
      firestore.collection('profiles');
  CollectionReference<Map<String, dynamic>> get _turbines =>
      firestore.collection('turbines');
  DocumentReference<Map<String, dynamic>> get _counter =>
      firestore.collection('meta').doc('turbineCounter');

  /// Un seul endroit pour gérer les erreurs : toute erreur inattendue
  /// devient une ServerException, et on garde la vraie cause dans la console.
  FutureResult<T> _guard<T>(FutureResult<T> Function() action) async {
    try {
      return await action();
    } on ServerException {
      rethrow;
    } on FirebaseException catch (e) {
      debugPrint('Firebase [${e.code}] ${e.message}');
      throw ServerException(reason: 'an error occured on the server');
    } catch (e) {
      debugPrint('Unexpected error: $e');
      throw ServerException(reason: 'an error occured on the server');
    }
  }

  String _randomCode() {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random.secure();
    return List.generate(10, (_) => chars[random.nextInt(chars.length)]).join();
  }

  //Authentification
  @override
  FutureResult<String> signIn({String email = '', String password = ''}) =>
      _guard<String>(() async {
        try {
          final credential = await firebaseAuth.signInWithEmailAndPassword(
            email: email,
            password: password,
          );
          return Success<String>(value: credential.user!.uid);
        } on FirebaseAuthException catch (e) {
          const invalid = [
            'invalid-credential',
            'wrong-password',
            'user-not-found',
            'invalid-email',
          ];
          throw ServerException(
            reason: invalid.contains(e.code) ? 'invalid' : e.code,
          );
        }
      });

  @override
  FutureResult<String> signUp({
    String fullName = '',
    String email = '',
    String password = '',
  }) => _guard<String>(() async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final uid = credential.user!.uid;

      await _profiles.doc(uid).set({
        'fullName': fullName,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return Success<String>(value: uid);
    } on FirebaseAuthException catch (e) {
      throw ServerException(
        reason: e.code == 'email-already-in-use'
            ? 'email address already exists in system'
            : e.code,
      );
    }
  });

  @override
  FutureResult<dynamic> signOut() => _guard<dynamic>(() async {
    await firebaseAuth.signOut();
    return Success();
  });

  //Lectures
  @override
  FutureResult<Profile> readProfile({String userId = ''}) =>
      _guard<Profile>(() async {
        final snap = await _profiles.doc(userId).get();
        final data = snap.data();
        if (data == null) throw ServerException(reason: 'profile not found');
        return Success<Profile>(
          value: ProfileFirebaseModel.fromMap(id: snap.id, map: data),
        );
      });

  @override
  FutureResult<int> readCount({String userId = ''}) => _guard<int>(() async {
    final snap = await _turbines
        .where('profileId', isEqualTo: userId)
        .count()
        .get();
    return Success<int>(value: snap.count ?? 0);
  });

  @override
  FutureResult<double> readTotalPowerW({String userId = ''}) =>
      _guard<double>(() async {
        final snap = await _turbines
            .where('profileId', isEqualTo: userId)
            .aggregate(sum('lastPowerW'))
            .get();
        return Success<double>(value: snap.getSum('lastPowerW') ?? 0.0);
      });

  @override
  FutureResult<List<Turbine>> readTurbines({String userId = ''}) =>
      _guard<List<Turbine>>(() async {
        final snap = await _turbines
            .where('profileId', isEqualTo: userId)
            .get();
        final turbines =
            snap.docs
                .map(
                  (doc) => TurbineFirebaseModel.fromMap(
                    id: int.parse(doc.id),
                    map: doc.data(),
                  ),
                )
                .toList()
              ..sort((a, b) => a.id.compareTo(b.id));
        return Success<List<Turbine>>(value: turbines);
      });

  @override
  FutureResult<PairingCode> readPairingCode({int turbineId = 0}) =>
      _guard<PairingCode>(() async {
        final snap = await _turbines
            .doc('$turbineId')
            .collection('pairingCodes')
            .orderBy('createdAt', descending: true)
            .limit(1)
            .get();
        if (snap.docs.isEmpty) {
          throw ServerException(reason: 'pairing code not found');
        }
        return Success<PairingCode>(
          value: PairingCodeFirebaseModel.fromMap(
            turbineId: turbineId,
            map: snap.docs.first.data(),
          ),
        );
      });

  @override
  FutureResult<dynamic> readTurbineActivation() => _guard<dynamic>(() async {
    return Success();
  });

  //Ecritures

  @override
  FutureResult<int> createTurbine({
    String userId = '',
    String serialNumber = '',
    String customName = '',
    Position position = const Position(),
  }) => _guard<int>(() async {
    final serial = serialNumber.trim();
    if (serial.isEmpty) {
      throw ServerException(reason: 'serial number required');
    }
    final newId = await firestore.runTransaction<int>((tx) async {
      final counterSnap = await tx.get(_counter);
      final next = ((counterSnap.data()?['next'] as num?)?.toInt() ?? 0) + 1;
      final turbineRef = _turbines.doc('$next');

      tx.set(_counter, {'next': next});
      tx.set(firestore.collection('serials').doc(Uri.encodeComponent(serial)), {
        'turbineId': next,
        'profileId': userId,
      });
      tx.set(turbineRef, {
        'profileId': userId,
        'serialNumber': serial,
        'customName': customName,
        'latitude': position.latitude,
        'longitude': position.longitude,
        'activated': false,
        'lastPowerW': 0.0,
        'lastSeenAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      });
      // Premier code d'appairage, valable 15 minutes
      tx.set(turbineRef.collection('pairingCodes').doc(), {
        'codeHash': _randomCode(),
        'createdAt': FieldValue.serverTimestamp(),
        'expiresAt': Timestamp.fromDate(
          DateTime.now().add(const Duration(minutes: 15)),
        ),
        'validatedAt': null,
      });
      return next;
    });
    return Success<int>(value: newId);
  });

  @override
  FutureResult<dynamic> updateTurbine({
    int turbineId = 0,
    String customName = '',
    Position position = const Position(),
  }) => _guard<dynamic>(() async {
    await _turbines.doc('$turbineId').update({
      'customName': customName,
      'latitude': position.latitude,
      'longitude': position.longitude,
    });
    return Success();
  });

  @override
  FutureResult<dynamic> deleteTurbine({int turbineId = 0}) =>
      _guard<dynamic>(() async {
        final turbineRef = _turbines.doc('$turbineId');
        final serial =
            (await turbineRef.get()).data()?['serialNumber'] as String?;
        final codes = await turbineRef.collection('pairingCodes').get();

        final batch = firestore.batch();
        for (final code in codes.docs) {
          batch.delete(code.reference);
        }
        if (serial != null) {
          batch.delete(
            firestore.collection('serials').doc(Uri.encodeComponent(serial)),
          );
        }
        batch.delete(turbineRef);
        await batch.commit();
        return Success();
      });
}
