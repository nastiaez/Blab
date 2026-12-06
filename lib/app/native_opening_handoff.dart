import 'dart:async';

import 'package:flutter/services.dart';

const _startupChannel = MethodChannel('blab/startup');

// After Flutter has rasterized, Android can omit the exit callback when no
// splash view is handed to the activity. Prefer explicit removal on the normal
// path, but never let the optional visual handoff block services or navigation.
const nativeOpeningHandoffDeadline = Duration(milliseconds: 750);

Future<void> waitForNativeOpeningHandoff({void Function(String)? trace}) async {
  trace?.call('native-opening-request');
  try {
    await _startupChannel
        .invokeMethod<void>('awaitVisible')
        .timeout(nativeOpeningHandoffDeadline);
    trace?.call('native-opening-visible');
  } on TimeoutException {
    trace?.call('native-opening-timeout');
  } on MissingPluginException {
    trace?.call('native-opening-unavailable');
  } on PlatformException {
    trace?.call('native-opening-unavailable');
  }
}
