import 'package:flutter_test/flutter_test.dart';
import 'package:haider/models/used/cityModel.dart';

void main() {
  group('CityModel', () {
    test('fromMap creates a valid model', () {
      final city = CityModel.fromMap(<String, dynamic>{'cityname': 'Cairo'});

      expect(city.cityname, 'Cairo');
    });

    test('fromMap handles a null cityname', () {
      final city = CityModel.fromMap(<String, dynamic>{});

      expect(city.cityname, isNull);
    });

    test('toMap serializes correctly', () {
      final map = CityModel(cityname: 'Alexandria').toMap();

      expect(map['cityname'], 'Alexandria');
    });

    test('copyWith creates a modified copy', () {
      final modified =
          CityModel(cityname: 'Cairo').copyWith(cityname: 'Giza');

      expect(modified.cityname, 'Giza');
    });

    test('copyWith preserves original values', () {
      final modified = CityModel(cityname: 'Cairo').copyWith();

      expect(modified.cityname, 'Cairo');
    });

    test('equality works correctly', () {
      final c1 = CityModel(cityname: 'Cairo');
      final c2 = CityModel(cityname: 'Cairo');
      final c3 = CityModel(cityname: 'Alex');

      expect(c1, equals(c2));
      expect(c1, isNot(equals(c3)));
    });

    test('hashCode is consistent with equality', () {
      final c1 = CityModel(cityname: 'Cairo');
      final c2 = CityModel(cityname: 'Cairo');

      expect(c1.hashCode, equals(c2.hashCode));
    });

    test('JSON serialization round-trip', () {
      final original = CityModel(cityname: 'Cairo');
      final decoded = CityModel.fromJson(original.toJson());

      expect(decoded.cityname, original.cityname);
    });

    test('toString includes the city name', () {
      expect(CityModel(cityname: 'Cairo').toString(), contains('Cairo'));
    });
  });
}
