import 'package:flutter/material.dart';
import 'package:hk_circle/design/components/empty_widget.dart';
import 'package:hk_circle/design/components/error_state_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SkeletonWarp extends StatelessWidget {
  final bool errorWhen;
  final bool isLoading;
  final bool emptyWhen;
  final String errorMessage;
  final VoidCallback onRetry;
  final Widget child;
  final Widget? emptyWidget;
  const SkeletonWarp(
      {super.key,
      required this.errorWhen,
      required this.isLoading,
      required this.errorMessage,
      required this.onRetry,
      this.emptyWhen = false,
      this.emptyWidget,
      required this.child});

  @override
  Widget build(BuildContext context) {
    if (errorWhen) {
      return ErrorStateWidget(
        title: 'Failed to load invoice info',
        message: errorMessage,
        onRetry: onRetry,
        retryButtonText: 'Retry',
      );
    }

    return emptyWhen
        ? emptyWidget ?? const EmptyWidget()
        : Skeletonizer(
            enabled: isLoading,
            child: child,
          );
  }
}
