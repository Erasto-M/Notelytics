import 'package:flutter_test/flutter_test.dart';
import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/ui/views/home/home_viewmodel.dart';

import '../helpers/test_helpers.dart';

void main() {
  HomeViewModel getModel() => HomeViewModel();

  group('HomeViewmodelTest -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());

    group('greeting -', () {
      test('Should return appropriate greeting based on time of day', () {
        final model = getModel();
        final greeting = model.greeting;
        expect(greeting, isA<String>());
        expect(
          greeting.contains('Morning') ||
              greeting.contains('Afternoon') ||
              greeting.contains('Evening'),
          true,
        );
      });
    });

    group('stats -', () {
      test('Should return non-negative note counts', () {
        final model = getModel();
        expect(model.totalNotes, greaterThanOrEqualTo(0));
        expect(model.todayNotes, greaterThanOrEqualTo(0));
        expect(model.favoriteNotes, greaterThanOrEqualTo(0));
        expect(model.aiNotes, greaterThanOrEqualTo(0));
      });
    });

    group('recentNotes -', () {
      test('Should return a list of note maps', () {
        final model = getModel();
        expect(model.recentNotes, isA<List>());
      });
    });
  });
}
