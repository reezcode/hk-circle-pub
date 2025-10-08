import 'package:flutter/material.dart';

import 'base_rs_text_field.dart';

class RsEmailField extends BaseRsTextField {
  const RsEmailField({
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
  TextInputType get keyboardType => TextInputType.emailAddress;

  @override
  bool get isObscured => false;

  @override
  Widget? buildSuffixIcon(BuildContext context, bool isEnabled) => null;
}
