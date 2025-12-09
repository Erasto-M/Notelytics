import 'package:flutter_test/flutter_test.dart';
import 'package:notelytics/app/app.locator.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('DocumentExtractorServiceTest -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}
