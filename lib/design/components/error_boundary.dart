import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/services/sentry_config.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:remixicon/remixicon.dart';

class ErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget? fallback;
  final Function(Object error, StackTrace stackTrace)? onError;

  const ErrorBoundary({
    super.key,
    required this.child,
    this.fallback,
    this.onError,
  });

  @override
  State<ErrorBoundary> createState() => _ErrorBoundaryState();
}

class _ErrorBoundaryState extends State<ErrorBoundary> {
  Object? _error;
  StackTrace? _stackTrace;

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return widget.fallback ??
          ErrorDisplayWidget(
            error: _error!,
            stackTrace: _stackTrace!,
            onRetry: () {
              setState(() {
                _error = null;
                _stackTrace = null;
              });
            },
          );
    }

    return ErrorCatcher(
      child: widget.child,
      onError: (error, stackTrace) {
        setState(() {
          _error = error;
          _stackTrace = stackTrace;
        });
        widget.onError?.call(error, stackTrace);

        SentryConfig.reportError(
          error: error,
          stackTrace: stackTrace,
          context: 'ErrorBoundary',
        );
      },
    );
  }
}

class ErrorCatcher extends StatelessWidget {
  final Widget child;
  final Function(Object error, StackTrace stackTrace)? onError;

  const ErrorCatcher({super.key, required this.child, this.onError});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        try {
          return child;
        } catch (error, stackTrace) {
          onError?.call(error, stackTrace);

          SentryConfig.reportError(
            error: error,
            stackTrace: stackTrace,
            context: 'ErrorCatcher',
          );

          return ErrorDisplayWidget(
            error: error,
            stackTrace: stackTrace,
            onRetry: () {
              if (context.mounted) {
                (context as Element).markNeedsBuild();
              }
            },
          );
        }
      },
    );
  }
}

class ErrorDisplayWidget extends StatefulWidget {
  final Object error;
  final StackTrace stackTrace;
  final VoidCallback? onRetry;

  const ErrorDisplayWidget({
    super.key,
    required this.error,
    required this.stackTrace,
    this.onRetry,
  });

  @override
  State<ErrorDisplayWidget> createState() => _ErrorDisplayWidgetState();
}

class _ErrorDisplayWidgetState extends State<ErrorDisplayWidget> {
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: kDebugMode ? AppColors.surface : AppColors.background,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(context.rsP(mobile: 24)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Remix.error_warning_line,
                  size: 64,
                  color: AppColors.error,
                ),
                24.vGap,
                Text(
                  _getErrorTitle(),
                  style: AppTextStyles.title.copyWith(
                    color: AppColors.error,
                    fontSize: kDebugMode ? null : context.rsF(mobile: 20),
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                16.vGap,
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: kDebugMode
                        ? Colors.transparent
                        : AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: kDebugMode
                        ? null
                        : Border.all(
                            color: AppColors.error.withOpacity(0.3),
                            width: 1,
                          ),
                  ),
                  child: Text(
                    _getErrorMessage(),
                    style: AppTextStyles.body.copyWith(
                      fontSize: kDebugMode ? null : context.rsF(mobile: 16),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                24.vGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.onRetry != null) ...[
                      ElevatedButton(
                        onPressed: widget.onRetry,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.onPrimary,
                          padding: EdgeInsets.symmetric(
                            horizontal: context.rsP(mobile: 24),
                            vertical: context.rsP(mobile: 12),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text('Retry'),
                      ),
                      16.hGap,
                    ],
                    // Only show details button in debug mode
                    if (kDebugMode)
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _showDetails = !_showDetails;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textSecondary,
                          side: BorderSide(color: AppColors.disabled),
                          padding: EdgeInsets.symmetric(
                            horizontal: context.rsP(mobile: 24),
                            vertical: context.rsP(mobile: 12),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          _showDetails ? 'Hide Details' : 'Show Details',
                        ),
                      ),
                  ],
                ),
                if (_showDetails && kDebugMode) ...[
                  24.vGap,
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(context.rsP(mobile: 16)),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.disabled),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Error Details:',
                              style: AppTextStyles.small.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            8.vGap,
                            SelectableText(
                              widget.error.toString(),
                              style: AppTextStyles.small.copyWith(
                                fontFamily: 'monospace',
                              ),
                            ),
                            16.vGap,
                            Text(
                              'Stack Trace:',
                              style: AppTextStyles.small.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            8.vGap,
                            SelectableText(
                              widget.stackTrace.toString(),
                              style: AppTextStyles.xSmall.copyWith(
                                fontFamily: 'monospace',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getErrorTitle() {
    if (kDebugMode) {
      return 'Debug Error';
    } else {
      return "Sorry, there is an error";
    }
  }

  String _getErrorMessage() {
    if (kDebugMode) {
      return widget.error.toString();
    } else {
      return 'Something went wrong. We apologize for the inconvenience. Please try again or contact support if the problem persists.';
    }
  }
}

class GlobalErrorHandler {
  static void initialize() {
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      _logError(details.exception, details.stack, 'FlutterError');
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      _logError(error, stack, 'PlatformError');
      return true;
    };
  }

  static void _logError(Object error, StackTrace? stack, String context) {
    if (kDebugMode) {
      debugPrint('Error: $error');
      if (stack != null) {
        debugPrint('StackTrace: $stack');
      }
    }

    SentryConfig.reportError(
      error: error,
      stackTrace: stack ?? StackTrace.current,
      context: context,
    );
  }
}
