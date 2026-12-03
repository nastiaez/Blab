import 'dart:io';
import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() async {
  final output = Platform.environment['BLAB_CONSENT_QA_OUT']!;
  await integrationDriver(
    onScreenshot: (name, bytes, [args]) async {
      await File('$output/$name.png').writeAsBytes(bytes, flush: true);
      return true;
    },
  );
}
