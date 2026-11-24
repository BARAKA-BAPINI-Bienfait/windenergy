import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:windenergy/features/data/repositories/turbine_repository_impl.dart';
import 'package:windenergy/features/data/services/db_service.dart';
import 'package:windenergy/features/domain/entities/pairing_code.dart';
import 'package:windenergy/features/domain/entities/position.dart';
import 'package:windenergy/features/domain/entities/profile.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/features/domain/repositories/turbine_repository.dart';
import 'package:windenergy/utils/exceptions.dart';
import 'package:windenergy/utils/result.dart';

class MockDbService extends Mock implements DbService {}

void main() {
  late MockDbService mockDbService;
  late TurbineRepositoryImpl turbineRepositoryImpl;

  setUp(() {
    mockDbService = MockDbService();
    turbineRepositoryImpl = TurbineRepositoryImpl(dbService: mockDbService);
  });

  // groupe createTurbine
  group("createTurbine", () {
    test("should return Success", () async {
      final serialNumber = "EO-BUNIA-26";
      final customName = "Eolienne_Nord_01";
      final position = Position(longitude: 30.245600, latitude: 1.584200);
      when(
        () => mockDbService.createTurbine(
          serialNumber: serialNumber,
          customName: customName,
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      ).thenAnswer((_) async => Success());
      final result = await turbineRepositoryImpl.createTurbine(
        serialNumber: serialNumber,
        customName: customName,
        position: position,
      );
      expect(result, Success());
    });

    test("should return error", () async {
      final serialNumber = "EO-BUNIA-26";
      final customName = "Eolienne_Nord_01";
      final position = Position(longitude: 30.245600, latitude: 1.584200);
      when(
        () => mockDbService.createTurbine(
          serialNumber: serialNumber,
          customName: customName,
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      ).thenThrow(ServerException());
      final result = await turbineRepositoryImpl.createTurbine(
        serialNumber: serialNumber,
        customName: customName,
        position: position,
      );
      expect(result, Error());
    });
  });

  //groupe deleteTurbine
  group("deleteTurbine", () {
    test("should return Success", () async {
      final turbineId = 001;
      when(() => mockDbService.deleteTurbine(turbineId: turbineId))
          .thenAnswer((_) async => Success());
      final result = await turbineRepositoryImpl.deleteTurbine(
        turbineId: turbineId,
      );
      expect(result, Success());
    });

    test("should return error", () async {
      final turbineId = 001;
      when(() => mockDbService.deleteTurbine(turbineId: turbineId))
          .thenThrow(ServerException());
      final result = await turbineRepositoryImpl.deleteTurbine(
        turbineId: turbineId,
      );
      expect(result, Error());
    });
  });

  // groupe readCount
  group("readCount", () {
    test("should return Success", () async {
      when(() => mockDbService.readCount())
          .thenAnswer((_) async => Success<Profile>());
      final result = await turbineRepositoryImpl.readCount();
      expect(result, Success<Profile>());
    });

    test("should return error", () async {
      when(() => mockDbService.readCount()).thenThrow(ServerException());
      final result = await turbineRepositoryImpl.readCount();
      expect(result, Error<Profile>());
    });
  });

  // groupe readaPairingCode
  group("readPairingCode", () {
    test("should return Success", () async {
      final turbineId = 002;
      when(() => mockDbService.readPairingCode(turbineId: turbineId))
          .thenAnswer((_) async => Success<PairingCode>());
      final result = await turbineRepositoryImpl.readPairingCode(
        turbineId: turbineId,
      );
      expect(result, Success<PairingCode>());
    });

    test("should return error", () async {
      final turbineId = 002;
      when(() => mockDbService.readPairingCode(turbineId: turbineId))
          .thenThrow(ServerException());
      final result = await turbineRepositoryImpl.readPairingCode(
        turbineId: turbineId,
      );
      expect(result, Error<PairingCode>());
    });
  });

  // groupe readTotalPowerW
  group("readTotalPowerW", () {
    test("should return Success", () async {
      when(() => mockDbService.readTotalPowerW())
          .thenAnswer((_) async => Success<double>());
      final result = await turbineRepositoryImpl.readTotalPowerW();
      expect(result, Success<double>());
    });

    test("should return error", () async {
      when(() => mockDbService.readTotalPowerW()).thenThrow(ServerException());
      final result = await turbineRepositoryImpl.readTotalPowerW();
      expect(result, Error<double>());
    });
  });

  // groupe readTurbineActivation
  group("readTurbineActivation", () {
    test("should return Success", () async {
      when(() => mockDbService.readTurbineActivation())
          .thenAnswer((_) async => Success());
      final result = await turbineRepositoryImpl.readTurbineActivation();
      expect(result, Success());
    });

    test("should return error", () async {
      when(() => mockDbService.readTurbineActivation())
          .thenThrow(ServerException());
      final result = await turbineRepositoryImpl.readTurbineActivation();
      expect(result, Error());
    });
  });

  // groupe readTurbines
  group("readTurbines", () {
    test("should return Success", () async {
      when(() => mockDbService.readTurbines())
          .thenAnswer((_) async => Success());
      final result = await turbineRepositoryImpl.readTurbines();
      expect(result, Success<List<Turbine>>());
    });

    test("should return error", () async {
      when(() => mockDbService.readTurbines()).thenThrow(ServerException());
      final result = await turbineRepositoryImpl.readTurbines();
      expect(result, Error<List<Turbine>>());
    });
  });

  // groupe updateTurbine
  group("updateTurbine", () {
    test("should return Success", () async {
      final turbineId = 001;
      final customName = "Eolienne_Sud_05";
      final position = Position(longitude: 30.237600, latitude: 5.284430);
      when(
        () => mockDbService.updateTurbine(
          turbineId: 0,
          customName: customName,
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      ).thenAnswer((_) async => Success());
      final result = await turbineRepositoryImpl.updateTurbine(
        turbineId: 0,
        customName: customName,
        position: position,
      );
      expect(result, Success());
    });

    test("should return error", () async {
      final serialNumber = "EO-BUNIA-26";
      final customName = "Eolienne_Nord_01";
      final position = Position(longitude: 30.245600, latitude: 1.584200);
      when(
        () => mockDbService.updateTurbine(
          turbineId: 0,
          customName: customName,
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      ).thenThrow(ServerException());
      final result = await turbineRepositoryImpl.updateTurbine(
        turbineId: 0,
        customName: customName,
        position: position,
      );
      expect(result, Error());
    });
  });
}
