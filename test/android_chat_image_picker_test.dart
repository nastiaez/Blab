import 'package:blab/features/chat/services/chat_image_picker.dart';
import 'package:blab/l10n/generated/app_localizations.dart';
import 'package:blab/shared/services/chat_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker_android/image_picker_android.dart';

// Decode the Android plugin's Pigeon request into plain values. The test
// inspects what crosses the platform boundary rather than a picker fake.
class _PickerRequestCodec extends StandardMessageCodec {
  const _PickerRequestCodec();

  @override
  Object? readValueOfType(int type, ReadBuffer buffer) => switch (type) {
    129 || 130 || 132 || 133 || 136 => readValue(buffer),
    _ => super.readValueOfType(type, buffer),
  };
}

void main() {
  const channel =
      'dev.flutter.pigeon.image_picker_android.ImagePickerApi.pickImages';
  const codec = _PickerRequestCodec();
  final calls = <Object?>[];
  final results = <PickedChatImage?>[];

  setUp(() {
    ImagePickerAndroid.registerWith();
    calls.clear();
    results.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(channel, (message) async {
          calls.add(codec.decodeMessage(message));
          // Native cancellation yields an empty path list.
          return codec.encodeMessage([<String>[]]);
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(channel, null);
  });

  Future<void> openAttachmentSheet(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                results.add(await const ChatImagePicker().pick(context));
              },
              child: const Text('Attach'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Attach'));
    await tester.pumpAndSettle();
    expect(find.text('Photos'), findsOneWidget);
    expect(find.text('Camera'), findsOneWidget);
  }

  testWidgets('Photos uses Android Photo Picker only for chat', (tester) async {
    await openAttachmentSheet(tester);
    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();
    expect(calls, [
      [
        [1, 0], // Gallery (the plugin also supplies its default camera).
        [null, null, 100],
        [false, true, null], // Single item, use Photo Picker.
      ],
    ]);
    expect(results, [null]);
    expect(find.text('Attach'), findsOneWidget);
  });

  testWidgets('Camera still launches the camera with existing sizing', (
    tester,
  ) async {
    await openAttachmentSheet(tester);
    await tester.tap(find.text('Camera'));
    await tester.pumpAndSettle();
    expect(calls, [
      [
        [0, 0], // Camera, rear-facing.
        [2400.0, null, 88],
        [false, false, null], // No leaked opt-in on the shared picker.
      ],
    ]);
    expect(results, [null]);
  });

  testWidgets('dismissing the source sheet launches neither picker', (
    tester,
  ) async {
    await openAttachmentSheet(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(calls, isEmpty);
    expect(results, [null]);
    expect(find.text('Attach'), findsOneWidget);
  });
}
