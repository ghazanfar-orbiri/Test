import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

enum RequestStatus { accept, reject, edit, delete, resend, archive, custom }

class RequestListItem extends StatefulWidget {
  const RequestListItem({
    super.key,
    required this.child,
    this.onTap,
    this.onResend,
    this.onDelete,
    this.status = RequestStatus.accept,
    this.rightStatus = RequestStatus.reject,
    this.leftActionLabel,
    this.rightActionLabel,
    this.leftActionIcon,
    this.rightActionIcon,
    this.leftActionColor,
    this.rightActionColor,
    this.leftActionTextColor,
    this.rightActionTextColor,
    this.actionExtentRatio = 0.25,
    this.enableLeftSlide = true,
    this.enableRightSlide = true,
    this.enableSwipe = true,
    this.closeOnScroll = true,
    this.borderRadius,
  });
  final Widget child;
  // Callbacks
  final VoidCallback? onTap;
  final VoidCallback? onResend;
  final VoidCallback? onDelete;
  // Action types
  final RequestStatus status;
  final RequestStatus rightStatus;
  // Customization
  final String? leftActionLabel;
  final String? rightActionLabel;
  final IconData? leftActionIcon;
  final IconData? rightActionIcon;
  final Color? leftActionColor;
  final Color? rightActionColor;
  final Color? leftActionTextColor;
  final Color? rightActionTextColor;
  // Behavior
  final double actionExtentRatio;
  final bool enableLeftSlide;
  final bool enableRightSlide;
  final bool enableSwipe;
  final bool closeOnScroll;
  final BorderRadius? borderRadius;
  @override
  State<RequestListItem> createState() => _RequestListItemState();
}

class _RequestListItemState extends State<RequestListItem>
    with SingleTickerProviderStateMixin {
  late final SlidableController _controller = SlidableController(this);
  // Gesture tracking
  double? _gestureStartDx;
  bool _hasOpenedLeft = false;
  bool _hasOpenedRight = false;
  bool _isGestureActive = false;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _resetGestureTracking() {
    setState(() {
      _gestureStartDx = null;
      _hasOpenedLeft = false;
      _hasOpenedRight = false;
      _isGestureActive = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // No swipe? Render plain child
    if (!widget.enableSwipe ||
        (widget.onResend == null && widget.onDelete == null)) {
      return widget.child;
    }
    // Get action metadata
    final leftMeta = _getActionMeta(widget.status, theme, isLeft: true);
    final rightMeta = _getActionMeta(widget.rightStatus, theme, isLeft: false);
    // Effective values (custom overrides default)
    final effectiveLeftColor = widget.leftActionColor ?? leftMeta.color;
    final effectiveRightColor = widget.rightActionColor ?? rightMeta.color;
    final effectiveLeftTextColor =
        widget.leftActionTextColor ?? leftMeta.textColor;
    final effectiveRightTextColor =
        widget.rightActionTextColor ?? rightMeta.textColor;
    final effectiveLeftIcon = widget.leftActionIcon ?? leftMeta.icon;
    final effectiveRightIcon = widget.rightActionIcon ?? rightMeta.icon;
    final effectiveLeftLabel = widget.leftActionLabel ?? leftMeta.label;
    final effectiveRightLabel = widget.rightActionLabel ?? rightMeta.label;
    final effectiveBorderRadius =
        widget.borderRadius ?? BorderRadius.circular(16);
    // Calculate if each direction should be enabled based on gesture state
    final effectiveEnableLeft = widget.enableLeftSlide &&
        widget.onResend != null &&
        (!_isGestureActive || !_hasOpenedRight);
    final effectiveEnableRight = widget.enableRightSlide &&
        widget.onDelete != null &&
        (!_isGestureActive || !_hasOpenedLeft);
    return Listener(
      onPointerDown: (event) {
        setState(() {
          _gestureStartDx = event.position.dx;
          _isGestureActive = true;
        });
      },
      onPointerMove: (event) {
        if (_gestureStartDx == null || !_isGestureActive) return;
        final currentActionType = _controller.actionPaneType.value;
        final dx = event.position.dx - _gestureStartDx!;
        // Track which direction has been opened
        if (dx > 20 && currentActionType == ActionPaneType.start) {
          _hasOpenedLeft = true;
        } else if (dx < -20 && currentActionType == ActionPaneType.end) {
          _hasOpenedRight = true;
        }
        // If trying to open opposite direction during same gesture, close instead
        if (_hasOpenedLeft && dx < -10) {
          _controller.close();
        } else if (_hasOpenedRight && dx > 10) {
          _controller.close();
        }
      },
      onPointerUp: (_) => _resetGestureTracking(),
      onPointerCancel: (_) => _resetGestureTracking(),
      child: Slidable(
        key: widget.key,
        controller: _controller,
        enabled: effectiveEnableLeft || effectiveEnableRight,
        closeOnScroll: widget.closeOnScroll,
        startActionPane: effectiveEnableLeft
            ? ActionPane(
                extentRatio: widget.actionExtentRatio,
                motion: const DrawerMotion(),
                children: [
                  CustomSlidableAction(
                    onPressed: (_) {
                      widget.onResend?.call();
                      _resetGestureTracking();
                    },
                    backgroundColor: effectiveLeftColor,
                    foregroundColor: effectiveLeftTextColor,
                    padding: EdgeInsets.zero,
                    borderRadius: BorderRadius.only(
                      topLeft: effectiveBorderRadius.topLeft,
                      bottomLeft: effectiveBorderRadius.bottomLeft,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          effectiveLeftIcon,
                          size: 28,
                          color: effectiveLeftTextColor,
                        ),
                        if (effectiveLeftLabel != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            effectiveLeftLabel,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: effectiveLeftTextColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              )
            : null,
        endActionPane: effectiveEnableRight
            ? ActionPane(
                extentRatio: widget.actionExtentRatio,
                motion: const DrawerMotion(),
                children: [
                  CustomSlidableAction(
                    onPressed: (_) {
                      widget.onDelete?.call();
                      _resetGestureTracking();
                    },
                    backgroundColor: effectiveRightColor,
                    foregroundColor: effectiveRightTextColor,
                    padding: EdgeInsets.zero,
                    borderRadius: BorderRadius.only(
                      topRight: effectiveBorderRadius.topRight,
                      bottomRight: effectiveBorderRadius.bottomRight,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          effectiveRightIcon,
                          size: 28,
                          color: effectiveRightTextColor,
                        ),
                        if (effectiveRightLabel != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            effectiveRightLabel,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: effectiveRightTextColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              )
            : null,
        child: widget.child,
      ),
    );
  }

  static _ActionMeta _getActionMeta(
    RequestStatus status,
    ThemeData theme, {
    required bool isLeft,
  }) {
    switch (status) {
      case RequestStatus.accept:
        return _ActionMeta(
          label: 'Accept',
          icon: Icons.check_circle_outline,
          color: theme.colorScheme.tertiary,
          textColor: theme.colorScheme.onTertiary,
        );
      case RequestStatus.reject:
        return _ActionMeta(
          label: 'Reject',
          icon: Icons.cancel_outlined,
          color: theme.colorScheme.error,
          textColor: theme.colorScheme.onError,
        );
      case RequestStatus.edit:
        return _ActionMeta(
          label: 'Edit',
          icon: Icons.edit_outlined,
          color: theme.colorScheme.primary,
          textColor: theme.colorScheme.onPrimary,
        );
      case RequestStatus.delete:
        return _ActionMeta(
          label: 'Delete',
          icon: Icons.delete_outline,
          color: theme.colorScheme.error,
          textColor: theme.colorScheme.onError,
        );
      case RequestStatus.resend:
        return const _ActionMeta(
          label: 'Resend',
          icon: Icons.refresh,
          color: Color(0xFF7C3AED), // purple
          textColor: Colors.white,
        );
      case RequestStatus.archive:
        return _ActionMeta(
          label: 'Archive',
          icon: Icons.archive_outlined,
          color: theme.colorScheme.secondary,
          textColor: theme.colorScheme.onSecondary,
        );
      case RequestStatus.custom:
        return _ActionMeta(
          label: null,
          icon: isLeft ? Icons.arrow_forward : Icons.arrow_back,
          color: isLeft ? theme.colorScheme.tertiary : theme.colorScheme.error,
          textColor:
              isLeft ? theme.colorScheme.onTertiary : theme.colorScheme.onError,
        );
    }
  }
}

// === Helper class to hold action metadata ===
class _ActionMeta {
  final String? label;
  final IconData icon;
  final Color color;
  final Color textColor;
  const _ActionMeta({
    required this.label,
    required this.icon,
    required this.color,
    required this.textColor,
  });
}
