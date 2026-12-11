@TestOn('browser')
library;

import 'dart:js_interop';

import 'package:arcgis_map_sdk_web/src/camera.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/fake_arcgis.dart';

void main() {
  late FakeView view;
  late FakeReactiveUtils reactiveUtils;
  final target = {
    'center': [-9.04877, 53.27412],
    'scale': 50000,
  }.jsify()! as JSObject;

  setUp(() {
    view = FakeView(FakeMap());
    reactiveUtils = installFakeReactiveUtils();
  });

  test('a ready view goes to the target at once', () async {
    await goToOnceReady(view.js, target);

    expect(view.goToTargets, [target]);
  });

  test('a view that is not ready yet goes to the target once it is', () async {
    view.ready = false;
    final moved = goToOnceReady(view.js, target);
    await Future<void>.delayed(Duration.zero);
    expect(view.goToTargets, isEmpty);

    view.ready = true;
    reactiveUtils.recheck();
    await moved;

    expect(view.goToTargets, [target]);
  });
}
