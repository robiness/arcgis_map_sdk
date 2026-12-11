import 'dart:js_interop';

import 'package:arcgis_map_sdk_web/js_interop/interop.dart';

/// Moves [view] to [target] once the view is ready.
///
/// A view becomes ready a moment after it is created, and `goTo` before that
/// rejects. So a camera move asked for while the map is still starting, such
/// as one to a place the app was opened at, would be lost.
Future<void> goToOnceReady(
  JsView view,
  JSObject target, [
  JSObject? options,
]) async {
  await reactiveUtils.whenOnce((() => view.ready.toJS).toJS).toDart;
  await view.goTo(target, options).toDart;
}
