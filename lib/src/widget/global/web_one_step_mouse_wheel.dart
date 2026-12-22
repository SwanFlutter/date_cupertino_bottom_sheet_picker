import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

class WebOneStepMouseWheel extends StatefulWidget {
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
  State<WebOneStepMouseWheel> createState() => _WebOneStepMouseWheelState();
}

class _WebOneStepMouseWheelState extends State<WebOneStepMouseWheel> {
  DateTime? _lastScrollTime;

  @override
  Widget build(BuildContext context) {
    // Enable for web AND desktop
    bool shouldEnable = false;
    if (kIsWeb) {
      shouldEnable = true;
    } else {
      // Check desktop platforms without using dart:io (to avoid web issues)
      // Use defaultTargetPlatform from flutter/foundation
      if (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux) {
        shouldEnable = true;
      }
    }

    if (!shouldEnable) return widget.child;

    return Listener(
      onPointerSignal: (event) {
        if (event is! PointerScrollEvent) return;

        final now = DateTime.now();
        // Debounce: Ignore events that come within 100ms of each other
        if (_lastScrollTime != null &&
            now.difference(_lastScrollTime!).inMilliseconds < 100) {
          return;
        }
        _lastScrollTime = now;

        GestureBinding.instance.pointerSignalResolver.register(event, (
          resolvedEvent,
        ) {
          if (!widget.controller.hasClients) return;

          final dy = (resolvedEvent as PointerScrollEvent).scrollDelta.dy;
          if (dy == 0) return;

          final current = widget.controller.selectedItem;
          final next = dy > 0 ? current + 1 : current - 1;
          final target = next.clamp(0, widget.itemCount - 1);
          if (target == current) return;

          widget.controller.animateToItem(
            target,
            duration: widget.duration,
            curve: widget.curve,
          );
        });
      },
      child: widget.child,
    );
  }
}
