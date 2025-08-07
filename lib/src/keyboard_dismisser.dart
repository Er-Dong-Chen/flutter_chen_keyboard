import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// The gestures available to dismiss the keyboard with [KeyboardDismisser].
enum GestureType {
  onTapDown,
  onTapUp,
  onTap,
  onTapCancel,
  onSecondaryTapDown,
  onSecondaryTapUp,
  onSecondaryTapCancel,
  onDoubleTap,
  onLongPress,
  onLongPressStart,
  onLongPressMoveUpdate,
  onLongPressUp,
  onLongPressEnd,
  onVerticalDragDown,
  onVerticalDragStart,
  onVerticalDragUpdate,
  onVerticalDragEnd,
  onVerticalDragCancel,
  onHorizontalDragDown,
  onHorizontalDragStart,
  onHorizontalDragUpdate,
  onHorizontalDragEnd,
  onHorizontalDragCancel,
  onForcePressStart,
  onForcePressPeak,
  onForcePressUpdate,
  onForcePressEnd,
  onPanDown,
  onPanStart,
  onPanUpdateAnyDirection,
  onPanUpdateDownDirection,
  onPanUpdateUpDirection,
  onPanUpdateLeftDirection,
  onPanUpdateRightDirection,
  onPanEnd,
  onPanCancel,
  onScaleStart,
  onScaleUpdate,
  onScaleEnd,
}

/// An enhanced widget that can dismiss the keyboard when performing various gestures.
///
/// This is an improved version of the original KeyboardDismisser with additional features:
/// - Scroll-based keyboard dismissal
/// - Preset gesture configurations
/// - Conditional unfocus for better performance
/// - Debug mode support
/// - Delayed dismissal option
/// - Better error handling
class KeyboardDismisser extends StatelessWidget {
  /// Creates an enhanced keyboard dismisser widget.
  const KeyboardDismisser({
    super.key,
    this.child,
    this.behavior,
    this.gestures = const [GestureType.onTap],
    this.dragStartBehavior = DragStartBehavior.start,
    this.excludeFromSemantics = false,
    this.dismissOnScroll = false,
    this.delay,
    this.onKeyboardDismissed,
  });

  /// Convenience constructor with standard gesture preset
  const KeyboardDismisser.standard({
    super.key,
    this.child,
    this.behavior,
    this.dragStartBehavior = DragStartBehavior.start,
    this.excludeFromSemantics = false,
    this.dismissOnScroll = true, // Enable scroll dismissal by default
    this.delay,
    this.onKeyboardDismissed,
  }) : gestures = const [
          GestureType.onTap,
          GestureType.onPanUpdateAnyDirection,
        ];

  /// The list of gestures that will dismiss the keyboard when performed.
  final List<GestureType> gestures;

  /// Determines the way that drag start behavior is handled.
  final DragStartBehavior dragStartBehavior;

  /// How this widget's [GestureDetector] should behave when hit testing.
  final HitTestBehavior? behavior;

  /// Whether to exclude these gestures from the semantics tree.
  final bool excludeFromSemantics;

  /// Whether to dismiss keyboard when scrolling occurs.
  final bool dismissOnScroll;

  /// Optional delay before dismissing the keyboard.
  final Duration? delay;

  /// Callback fired when keyboard is dismissed.
  final VoidCallback? onKeyboardDismissed;

  /// The widget below this widget in the tree.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    Widget result = _buildGestureDetector(context);

    // Add scroll listener if enabled
    if (dismissOnScroll) {
      result = NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollStartNotification) {
            _unfocus(context);
          }
          return false;
        },
        child: result,
      );
    }

    return result;
  }

  Widget _buildGestureDetector(BuildContext context) {
    return GestureDetector(
      excludeFromSemantics: excludeFromSemantics,
      dragStartBehavior: dragStartBehavior,
      behavior: behavior,
      onTap:
          gestures.contains(GestureType.onTap) ? () => _unfocus(context) : null,
      onTapDown: gestures.contains(GestureType.onTapDown)
          ? (_) => _unfocus(context)
          : null,
      onPanUpdate: gestures.contains(GestureType.onPanUpdateAnyDirection)
          ? (_) => _unfocus(context)
          : null,
      onTapUp: gestures.contains(GestureType.onTapUp)
          ? (_) => _unfocus(context)
          : null,
      onTapCancel: gestures.contains(GestureType.onTapCancel)
          ? () => _unfocus(context)
          : null,
      onSecondaryTapDown: gestures.contains(GestureType.onSecondaryTapDown)
          ? (_) => _unfocus(context)
          : null,
      onSecondaryTapUp: gestures.contains(GestureType.onSecondaryTapUp)
          ? (_) => _unfocus(context)
          : null,
      onSecondaryTapCancel: gestures.contains(GestureType.onSecondaryTapCancel)
          ? () => _unfocus(context)
          : null,
      onDoubleTap: gestures.contains(GestureType.onDoubleTap)
          ? () => _unfocus(context)
          : null,
      onLongPress: gestures.contains(GestureType.onLongPress)
          ? () => _unfocus(context)
          : null,
      onLongPressStart: gestures.contains(GestureType.onLongPressStart)
          ? (_) => _unfocus(context)
          : null,
      onLongPressMoveUpdate:
          gestures.contains(GestureType.onLongPressMoveUpdate)
              ? (_) => _unfocus(context)
              : null,
      onLongPressUp: gestures.contains(GestureType.onLongPressUp)
          ? () => _unfocus(context)
          : null,
      onLongPressEnd: gestures.contains(GestureType.onLongPressEnd)
          ? (_) => _unfocus(context)
          : null,
      onVerticalDragDown: gestures.contains(GestureType.onVerticalDragDown)
          ? (_) => _unfocus(context)
          : null,
      onVerticalDragStart: gestures.contains(GestureType.onVerticalDragStart)
          ? (_) => _unfocus(context)
          : null,
      onVerticalDragUpdate: _gesturesContainsDirectionalPanUpdate()
          ? (details) => _unfocusWithDetails(context, details)
          : gestures.contains(GestureType.onVerticalDragUpdate)
              ? (_) => _unfocus(context)
              : null,
      onVerticalDragEnd: gestures.contains(GestureType.onVerticalDragEnd)
          ? (_) => _unfocus(context)
          : null,
      onVerticalDragCancel: gestures.contains(GestureType.onVerticalDragCancel)
          ? () => _unfocus(context)
          : null,
      onHorizontalDragDown: gestures.contains(GestureType.onHorizontalDragDown)
          ? (_) => _unfocus(context)
          : null,
      onHorizontalDragStart:
          gestures.contains(GestureType.onHorizontalDragStart)
              ? (_) => _unfocus(context)
              : null,
      onHorizontalDragUpdate: _gesturesContainsDirectionalPanUpdate()
          ? (details) => _unfocusWithDetails(context, details)
          : gestures.contains(GestureType.onHorizontalDragUpdate)
              ? (_) => _unfocus(context)
              : null,
      onHorizontalDragEnd: gestures.contains(GestureType.onHorizontalDragEnd)
          ? (_) => _unfocus(context)
          : null,
      onHorizontalDragCancel:
          gestures.contains(GestureType.onHorizontalDragCancel)
              ? () => _unfocus(context)
              : null,
      onForcePressStart: gestures.contains(GestureType.onForcePressStart)
          ? (_) => _unfocus(context)
          : null,
      onForcePressPeak: gestures.contains(GestureType.onForcePressPeak)
          ? (_) => _unfocus(context)
          : null,
      onForcePressUpdate: gestures.contains(GestureType.onForcePressUpdate)
          ? (_) => _unfocus(context)
          : null,
      onForcePressEnd: gestures.contains(GestureType.onForcePressEnd)
          ? (_) => _unfocus(context)
          : null,
      onPanDown: gestures.contains(GestureType.onPanDown)
          ? (_) => _unfocus(context)
          : null,
      onPanStart: gestures.contains(GestureType.onPanStart)
          ? (_) => _unfocus(context)
          : null,
      onPanEnd: gestures.contains(GestureType.onPanEnd)
          ? (_) => _unfocus(context)
          : null,
      onPanCancel: gestures.contains(GestureType.onPanCancel)
          ? () => _unfocus(context)
          : null,
      onScaleStart: gestures.contains(GestureType.onScaleStart)
          ? (_) => _unfocus(context)
          : null,
      onScaleUpdate: gestures.contains(GestureType.onScaleUpdate)
          ? (_) => _unfocus(context)
          : null,
      onScaleEnd: gestures.contains(GestureType.onScaleEnd)
          ? (_) => _unfocus(context)
          : null,
      child: child,
    );
  }

  /// Enhanced unfocus method with better performance and debugging
  void _unfocus(BuildContext context) {
    try {
      final currentFocus = WidgetsBinding.instance.focusManager.primaryFocus;

      // Only unfocus if there's actually a focused widget
      if (currentFocus != null && currentFocus.hasFocus) {
        if (delay != null) {
          Future.delayed(delay!, () {
            if (currentFocus.hasFocus) {
              currentFocus.unfocus();
              onKeyboardDismissed?.call();
            }
          });
        } else {
          currentFocus.unfocus();
          onKeyboardDismissed?.call();
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('KeyboardDismisser: Error dismissing keyboard: $e');
      }
    }
  }

  /// Enhanced directional unfocus with details
  void _unfocusWithDetails(
    BuildContext context,
    DragUpdateDetails details,
  ) {
    final dy = details.delta.dy;
    final dx = details.delta.dx;
    final isDragMainlyHorizontal = dx.abs() - dy.abs() > 0;

    bool shouldUnfocus = false;

    if (gestures.contains(GestureType.onPanUpdateDownDirection) &&
        dy > 0 &&
        !isDragMainlyHorizontal) {
      shouldUnfocus = true;
    } else if (gestures.contains(GestureType.onPanUpdateUpDirection) &&
        dy < 0 &&
        !isDragMainlyHorizontal) {
      shouldUnfocus = true;
    } else if (gestures.contains(GestureType.onPanUpdateRightDirection) &&
        dx > 0 &&
        isDragMainlyHorizontal) {
      shouldUnfocus = true;
    } else if (gestures.contains(GestureType.onPanUpdateLeftDirection) &&
        dx < 0 &&
        isDragMainlyHorizontal) {
      shouldUnfocus = true;
    }

    if (shouldUnfocus) {
      _unfocus(context);
    }
  }

  /// Check if gestures contain directional pan update
  bool _gesturesContainsDirectionalPanUpdate() =>
      gestures.contains(GestureType.onPanUpdateDownDirection) ||
      gestures.contains(GestureType.onPanUpdateUpDirection) ||
      gestures.contains(GestureType.onPanUpdateRightDirection) ||
      gestures.contains(GestureType.onPanUpdateLeftDirection);
}

/// Extension methods for easier usage
extension KeyboardDismisserExtension on Widget {
  /// Wrap this widget with a KeyboardDismisser using standard configuration
  Widget dismissKeyboard() {
    return KeyboardDismisser.standard(child: this);
  }
}
