import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

class WebOneStepMouseWheel extends StatelessWidget {
  final FixedExtentScrollController controller;
  final int itemCount;
  final Widget child;
  final Duration duration;
  final Curve curve;

  const WebOneStepMouseWheel({
    super.key,
    required this.controller,
    required this.itemCount,
    required this.child,
    this.duration = const Duration(milliseconds: 120),
    this.curve = Curves.easeOutCubic,
  });

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return child;

    return Listener(
      onPointerSignal: (event) {
        if (event is! PointerScrollEvent) return;

        GestureBinding.instance.pointerSignalResolver.register(
          event,
          (resolvedEvent) {
            if (!controller.hasClients) return;

            final dy = (resolvedEvent as PointerScrollEvent).scrollDelta.dy;
            if (dy == 0) return;

            final current = controller.selectedItem;
            final next = dy > 0 ? current + 1 : current - 1;
            final target = next.clamp(0, itemCount - 1);
            if (target == current) return;

            controller.animateToItem(
              target,
              duration: duration,
              curve: curve,
            );
          },
        );
      },
      child: child,
    );
  }
}
