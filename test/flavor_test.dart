import 'package:flutter_test/flutter_test.dart';
import 'package:movie_review_app/core/config/flavor.dart';

void main() {
  // flutter_test reports Android as the target platform by default.
  test('each flavor uses its own Firebase Android app in the shared project', () {
    final options = {for (final flavor in Flavor.values) flavor: flavor.firebaseOptions};

    expect(options.values.map((o) => o.appId).toSet(), hasLength(Flavor.values.length));
    expect(options.values.map((o) => o.projectId).toSet(), {'abcd-adc2c'});
  });

  test('builds without a flavor fall back to prod', () {
    expect(Flavor.current, Flavor.prod);
  });

  test('only non-production flavors show a banner', () {
    expect(Flavor.prod.bannerLabel, isNull);
    expect(Flavor.dev.bannerLabel, 'DEV');
    expect(Flavor.staging.bannerLabel, 'STAGING');
  });
}
