import 'package:flutter/material.dart';
import 'package:uber_clone/constants/colors.dart';
import 'package:uber_clone/constants/themes.dart';

class CustomTextFormField extends StatelessWidget {
  CustomTextFormField({
    required this.labelText,
    required this.controller,
    this.obscureText = false,
    this.hintStyle,
    super.key,
    this.enabled = true,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.suffixIcon,
    this.maxLines = 1,
    this.validator,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.sentences,
    this.onChanged,
    this.readOnly = false,
    this.onTap,
    this.prefixIcon,
  });

  final String labelText;
  final bool obscureText;
  final bool readOnly;
  final int maxLines;
  final TextEditingController controller;
  final bool enabled;
  final TextStyle? hintStyle;
  final AutovalidateMode? autovalidateMode;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final void Function(String)? onChanged;
  final VoidCallback? onTap;
  final Widget? prefixIcon;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly,
      maxLines: maxLines,
      textCapitalization: textCapitalization,
      keyboardType: keyboardType,
      onTap: onTap,
      autovalidateMode: autovalidateMode,
      cursorColor: AppColors.primaryColor,
      enabled: enabled,
      style: AppThemes.f16w400,
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: labelText,
        hintStyle:
            hintStyle ?? AppThemes.f16w400.copyWith(color: Color(0xFF888888)),
        prefixIcon: prefixIcon,
        border: const OutlineInputBorder(
          // borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.primaryColor),
        ),
        enabledBorder: OutlineInputBorder(
          // borderRadius: const BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.primaryColor),
        ),
        focusedBorder: OutlineInputBorder(
          // borderRadius: const BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.primaryColor),
        ),
        errorBorder: const OutlineInputBorder(
          // borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          // borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
        helperText: '',
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 18,
        ),
        suffixIcon: suffixIcon, // Use suffixButton here
      ),
      onChanged: onChanged,
      validator: validator,
    );
  }
}
