import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// For Android routes entered by replacement: system Back must use the same
/// logical parent as the screen's own Back action, not dismiss the activity.
class AndroidBackDestination extends StatelessWidget {
  const AndroidBackDestination({
    super.key,
    required this.onBack,
    required this.child,
  });

  final VoidCallback onBack;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return child;
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onBack();
      },
      child: child,
    );
  }
}
