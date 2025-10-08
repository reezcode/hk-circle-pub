import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';

import '../../../style/app_colors.dart';
import '../../../style/app_text_styles.dart';
import 'base_rs_text_field.dart';

class RsPasswordField extends BaseRsTextField {
  const RsPasswordField({
    super.key,
    required super.controller,
    required super.label,
    super.hintText,
    super.prefixIcon,
    super.suffixIcon,
    super.isEnabled = true,
    super.isRequired = false,
    super.errorText,
    super.onChanged,
    super.onTap,
    super.textInputAction,
    super.onSubmitted,
    super.maxLines = 1,
    super.maxLength,
    super.textCapitalization = TextCapitalization.none,
    super.contentPadding,
    super.autofocus = false,
  });

  @override
  TextInputType get keyboardType => TextInputType.visiblePassword;

  @override
  bool get isObscured => true;

  @override
  Widget? buildSuffixIcon(BuildContext context, bool isEnabled) => null;

  @override
  State<BaseRsTextField> createState() => _RsPasswordFieldState();
}

class _RsPasswordFieldState extends BaseRsTextFieldState {
  bool _isPasswordVisible = false;

  @override
  RsPasswordField get widget => super.widget as RsPasswordField;

  @override
  Widget? get buildSuffixIcon {
    if (widget.suffixIcon != null) {
      return widget.suffixIcon;
    }

    return IconButton(
      icon: Icon(
        _isPasswordVisible
            ? Icons.visibility_outlined
            : Icons.visibility_off_outlined,
        color: widget.isEnabled ? AppColors.textSecondary : AppColors.disabled,
        size: context.rsF(mobile: 20),
      ),
      onPressed: widget.isEnabled
          ? () {
              setState(() {
                _isPasswordVisible = !_isPasswordVisible;
              });
            }
          : null,
    );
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
          focusNode: focusNode,
          enabled: widget.isEnabled,
          autofocus: widget.autofocus,
          obscureText: !_isPasswordVisible, // Override the obscured logic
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
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.disabled),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: widget.errorText != null
                    ? AppColors.error.withOpacity(0.3)
                    : AppColors.disabled,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: widget.errorText != null
                    ? AppColors.error
                    : AppColors.primary,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: AppColors.error,
                width: 1,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: AppColors.error,
                width: 2,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: AppColors.disabled.withOpacity(0.5),
                width: 1,
              ),
            ),

            // Content padding
            contentPadding: widget.contentPadding ??
                EdgeInsets.symmetric(
                    horizontal: context.rsP(mobile: 16),
                    vertical: context.rsP(mobile: 16)),

            // Icons
            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    color: widget.isEnabled
                        ? (isFocused
                            ? AppColors.primary
                            : AppColors.textSecondary)
                        : AppColors.disabled,
                    size: context.rsF(mobile: 20),
                  )
                : null,
            suffixIcon: buildSuffixIcon,

            // Error handling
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
