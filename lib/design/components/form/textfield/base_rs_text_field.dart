import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';

import '../../../style/app_colors.dart';
import '../../../style/app_text_styles.dart';

abstract class BaseRsTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool isEnabled;
  final bool isRequired;
  final String? errorText;
  final Function(String)? onChanged;
  final Function()? onTap;
  final TextInputAction? textInputAction;
  final Function(String)? onSubmitted;
  final int? maxLines;
  final int? maxLength;
  final TextCapitalization textCapitalization;
  final EdgeInsets? contentPadding;
  final bool autofocus;

  const BaseRsTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.isEnabled = true,
    this.isRequired = false,
    this.errorText,
    this.onChanged,
    this.onTap,
    this.textInputAction,
    this.onSubmitted,
    this.maxLines = 1,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.contentPadding,
    this.autofocus = false,
  });

  TextInputType get keyboardType;

  bool get isObscured;

  Widget? buildSuffixIcon(BuildContext context, bool isEnabled);

  @override
  State<BaseRsTextField> createState() => BaseRsTextFieldState();
}

class BaseRsTextFieldState extends State<BaseRsTextField> {
  bool _isFocused = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  FocusNode get focusNode => _focusNode;
  bool get isFocused => _isFocused;

  Widget? get buildSuffixIcon {
    if (widget.suffixIcon != null) {
      return widget.suffixIcon;
    }
    return widget.buildSuffixIcon(context, widget.isEnabled);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        if (widget.label.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: context.rsP(mobile: 8)),
            child: Row(
              children: [
                Text(
                  widget.label,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w500,
                    color: widget.isEnabled
                        ? AppColors.textPrimary
                        : AppColors.disabled,
                  ),
                ),
                if (widget.isRequired)
                  Text(
                    ' *',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.error,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),

        // Text Field
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          enabled: widget.isEnabled,
          autofocus: widget.autofocus,
          obscureText: widget.isObscured,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          textCapitalization: widget.textCapitalization,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          onChanged: widget.onChanged,
          onTap: widget.onTap,
          onSubmitted: widget.onSubmitted,
          style: AppTextStyles.body.copyWith(
            color:
                widget.isEnabled ? AppColors.textPrimary : AppColors.disabled,
          ),
          decoration: InputDecoration(
            hintText: widget.hintText ?? widget.label,
            hintStyle: AppTextStyles.body.copyWith(
              color: widget.isEnabled
                  ? AppColors.textSecondary.withOpacity(0.6)
                  : AppColors.disabled,
            ),
            filled: true,
            fillColor: widget.isEnabled
                ? AppColors.background
                : AppColors.disabled.withOpacity(0.1),

            // Border styles
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.rsP(mobile: 8)),
              borderSide: BorderSide(color: AppColors.disabled),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.rsP(mobile: 8)),
              borderSide: BorderSide(
                color: widget.errorText != null
                    ? AppColors.error.withOpacity(0.3)
                    : AppColors.disabled,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.rsP(mobile: 8)),
              borderSide: BorderSide(
                color: widget.errorText != null
                    ? AppColors.error
                    : AppColors.primary,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.rsP(mobile: 8)),
              borderSide: BorderSide(
                color: AppColors.error,
                width: 1,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.rsP(mobile: 8)),
              borderSide: BorderSide(
                color: AppColors.error,
                width: 2,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.rsP(mobile: 8)),
              borderSide: BorderSide(
                color: AppColors.disabled.withOpacity(0.5),
                width: 1,
              ),
            ),

            contentPadding: widget.contentPadding ??
                EdgeInsets.symmetric(
                    horizontal: context.rsP(mobile: 16),
                    vertical: context.rsP(mobile: 16)),

            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    color: widget.isEnabled
                        ? (_isFocused
                            ? AppColors.primary
                            : AppColors.textSecondary)
                        : AppColors.disabled,
                    size: context.rsF(mobile: 20),
                  )
                : null,
            suffixIcon: buildSuffixIcon,

            errorText: widget.errorText,
            errorStyle: AppTextStyles.body.copyWith(
              color: AppColors.error,
              fontSize: context.rsF(mobile: 12),
            ),
          ),
        ),
      ],
    );
  }
}
