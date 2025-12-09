import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';

class CustomFlushBar {
  static void show(
    BuildContext context, {
    required String message,
    Color backgroundColor = Colors.blue,
    Color textColor = Colors.white,
    IconData? icon,
    Duration duration = const Duration(seconds: 3),
    FlushBarPosition position = FlushBarPosition.top,
  }) {
    // Get the overlay from the navigator's overlay
    final navigatorState = StackedService.navigatorKey?.currentState;
    final overlayState = navigatorState?.overlay;

    if (overlayState == null) {
      // Fallback: try to get overlay from the provided context
      final fallbackOverlay = Overlay.maybeOf(context);
      if (fallbackOverlay == null) {
        debugPrint('CustomFlushBar: No Overlay found in context');
        return;
      }
      _showOverlay(fallbackOverlay, message, backgroundColor, textColor, icon,
          position, duration);
      return;
    }

    _showOverlay(overlayState, message, backgroundColor, textColor, icon,
        position, duration);
  }

  static void _showOverlay(
    OverlayState overlayState,
    String message,
    Color backgroundColor,
    Color textColor,
    IconData? icon,
    FlushBarPosition position,
    Duration duration,
  ) {
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => _FlushBarWidget(
        message: message,
        backgroundColor: backgroundColor,
        textColor: textColor,
        icon: icon,
        position: position,
        onDismiss: () {
          if (overlayEntry.mounted) {
            overlayEntry.remove();
          }
        },
      ),
    );

    overlayState.insert(overlayEntry);

    // Auto dismiss after duration
    Future.delayed(duration, () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }

  // Convenience methods for common use cases
  static void success(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.green,
      icon: Icons.check_circle,
    );
  }

  static void error(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.red,
      icon: Icons.error,
    );
  }

  static void warning(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.orange,
      icon: Icons.warning,
    );
  }

  static void info(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.blue,
      icon: Icons.info,
    );
  }
}

enum FlushBarPosition { top, bottom }

class _FlushBarWidget extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;
  final FlushBarPosition position;
  final VoidCallback onDismiss;

  const _FlushBarWidget({
    required this.message,
    required this.backgroundColor,
    required this.textColor,
    this.icon,
    required this.position,
    required this.onDismiss,
  });

  @override
  State<_FlushBarWidget> createState() => _FlushBarWidgetState();
}

class _FlushBarWidgetState extends State<_FlushBarWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, widget.position == FlushBarPosition.top ? -1 : 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _dismiss() async {
    await _controller.reverse();
    widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.position == FlushBarPosition.top ? 0 : null,
      bottom: widget.position == FlushBarPosition.bottom ? 0 : null,
      left: 0,
      right: 0,
      child: SlideTransition(
        position: _slideAnimation,
        child: Material(
          color: Colors.transparent,
          child: SafeArea(
            minimum: const EdgeInsets.symmetric(vertical: 8),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: widget.backgroundColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.icon != null) ...[
                    Icon(
                      widget.icon,
                      color: widget.textColor,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Text(
                      widget.message,
                      style: TextStyle(
                        color: widget.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _dismiss,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        Icons.close,
                        color: widget.textColor.withOpacity(0.8),
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
