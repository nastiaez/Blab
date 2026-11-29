import 'package:flutter_svg/flutter_svg.dart';

import 'package:flutter/material.dart';
import 'curl_points.dart';

/// The Blab wordmark assembles itself from its existing vector letterforms.
///
/// The motion stays deliberately short and non-looping so it can run while the
/// startup resolver does real work without turning launch into a brand gate.
class BlabWordmarkAnimation extends StatefulWidget {
  const BlabWordmarkAnimation({
    this.animate = true,
    this.onCompleted,
    this.width = 198,
    this.startAfter,
    super.key,
  });

  static const handoffHold = Duration.zero;
  static const motionDuration = Duration(milliseconds: 1710);
  static const duration = Duration(milliseconds: 1710);

  final bool animate;
  final VoidCallback? onCompleted;
  final double width;
  final Future<void>? startAfter;

  @override
  State<BlabWordmarkAnimation> createState() => _BlabWordmarkAnimationState();
}

class _BlabWordmarkAnimationState extends State<BlabWordmarkAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: BlabWordmarkAnimation.motionDuration,
      value: widget.animate ? 0 : 1,
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) widget.onCompleted?.call();
    });
    if (widget.animate) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (widget.startAfter != null) await widget.startAfter;
        if (mounted) _controller.forward();
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onCompleted?.call();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: 'Blab',
      child: SizedBox(
        width: widget.width,
        height: widget.width * 72 / 198,
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: 198,
            height: 72,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => _WordmarkFrame(t: _controller.value),
            ),
          ),
        ),
      ),
    );
  }
}

class _WordmarkFrame extends StatelessWidget {
  const _WordmarkFrame({required this.t});
  final double t;
  @override
  Widget build(BuildContext context) {
    // A moving front colors only the ink that is changing.
    final elapsed =
        (t * BlabWordmarkAnimation.motionDuration.inMilliseconds - 320).clamp(
          0.0,
          1390.0,
        );
    // Keep the opening identical; stretch only the arrow beat and final hold.
    final ms = elapsed <= 390 ? elapsed : 390 + (elapsed - 390) / 2.5;
    final front = (ms / 565).clamp(0.0, 1.0) * 1.78;
    final arrow = Curves.easeInOutSine.transform(
      ((ms - 390) / 260).clamp(0.0, 1.0),
    );
    Widget masked(Widget child, bool settled) => ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (r) =>
          LinearGradient(
            colors: settled
                ? [Colors.black, Colors.transparent]
                : [Colors.transparent, Colors.black],
          ).createShader(
            Rect.fromLTRB(
              (front - .78) * r.width,
              0,
              (front - .53) * r.width,
              r.height,
            ),
          ),
      child: child,
    );
    final logo = SvgPicture.asset(
      'assets/onboarding/blab-logo-official-black.svg',
    );
    final finishedInk = ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (r) =>
          const LinearGradient(
            colors: [Colors.black, Colors.transparent],
          ).createShader(
            Rect.fromLTRB(
              (.875 + .14 * arrow) * r.width,
              0,
              (.91 + .14 * arrow) * r.width,
              r.height,
            ),
          ),
      child: logo,
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRect(child: masked(CustomPaint(painter: _Curls(front)), false)),
        masked(finishedInk, true),
      ],
    );
  }
}

class _Curls extends CustomPainter {
  const _Curls(this.t);
  final double t;
  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 891;
    canvas.translate(0, (size.height - 322 * k) / 2);
    canvas.scale(k);
    final pen = Paint()
      ..shader = LinearGradient(
        colors: const [Color(0xffD4694A), Color(0xffD4694A), Colors.black],
        stops: const [0, .55, 1],
      ).createShader(Rect.fromLTRB((t - .53) * 891, 0, t * 891, 322))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 32
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    for (var j = 0; j < curlPairs.length; j++) {
      final row = curlPairs[j];
      final path = Path();
      for (var i = 0; i < row.length; i += 4) {
        final t = j < 3
            ? Curves.easeInOutSine.transform((this.t / .99).clamp(0.0, 1.0))
            : Curves.easeInOut.transform(
                ((this.t - row[i] / 891) / .53).clamp(0.0, 1.0),
              );
        final x = row[i] + (row[i + 2] - row[i]) * t;
        final y = row[i + 1] + (row[i + 3] - row[i + 1]) * t;
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, pen);
    }
  }

  @override
  bool shouldRepaint(_Curls old) => old.t != t;
}
