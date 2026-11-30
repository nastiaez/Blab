import 'package:blab/shared/widgets/actions/blab_auth_method_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const labels = [
    'Continue with Google',
    'Continue with Apple',
    'Continue with email',
    'Mit E-Mail-Adresse fortfahren',
  ];
  for (final scale in [1.0, 1.94, 2.0]) {
    testWidgets('auth labels remain readable and tappable at $scale', (
      tester,
    ) async {
      var taps = 0;
      for (final label in labels) {
        await tester.pumpWidget(
          MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(scale)),
              child: Scaffold(
                body: Center(
                  child: SizedBox(
                    width: 335,
                    child: BlabAuthMethodButton.onboarding(
                      label: label,
                      leading: Icon(
                        Icons.email_outlined,
                        size: 22,
                        key: ValueKey('icon:$label'),
                      ),
                      onPressed: () => taps++,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        final text = find.text(label);
        final button = find.ancestor(
          of: text,
          matching: find.byType(OutlinedButton),
        );
        final b = tester.getRect(button);
        final explicitIcon = tester.getRect(
          find.byKey(ValueKey('icon:$label')),
        );
        final paragraph = tester.renderObject<RenderParagraph>(text);
        final lines = paragraph.getBoxesForSelection(
          TextSelection(baseOffset: 0, extentOffset: label.length),
        );
        expect(lines, isNotEmpty);
        for (final line in scale > 1 ? lines : []) {
          final painted = line.toRect().shift(
            paragraph.localToGlobal(Offset.zero),
          );
          expect(painted.overlaps(explicitIcon), isFalse, reason: label);
          expect(painted.top, greaterThanOrEqualTo(b.top), reason: label);
          expect(painted.bottom, lessThanOrEqualTo(b.bottom), reason: label);
        }
        if (scale == 1) expect(b.height, 56);
        await tester.tap(text);
      }
      expect(taps, labels.length);
      expect(tester.takeException(), isNull);
    });
  }
}
