import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core.dart';

class CustomFormField extends StatefulWidget {
  final Stream stream;
  final Function(String) onChanged;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? nextAction;
  final int? maxLength;
  final int? maxLines;
  final String? initValue;
  final Widget? preIcon;
  final Widget? postIcon;
  final String? label;
  final String? hint;
  final String? helperText;
  final bool floatingLabel;
  final List <TextInputFormatter>? formatters;
  final bool? readOnly;

  const CustomFormField({
    required this.stream, required this.onChanged, super.key,
    this.isPassword = false,
    this.keyboardType,
    this.nextAction,
    this.maxLength,
    this.maxLines = 1,
    this.initValue,
    this.preIcon,
    this.postIcon,
    this.label,
    this.hint,
    this.helperText,
    this.floatingLabel = false,
    this.formatters,
    this.readOnly = false,
  });

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: widget.stream,
      builder: (ctx, snapShot) {
        return TextFormField(
          onChanged: widget.onChanged,
          obscureText: widget.isPassword,
          obscuringCharacter: "*",
          keyboardType: widget.keyboardType,
          textInputAction: widget.nextAction,
          maxLength: widget.maxLength,
          maxLines: widget.maxLines,
          initialValue: widget.initValue,
          inputFormatters: widget.formatters,
          style: CustomTextStyle.kFormFieldTextStyle,
          readOnly: widget.readOnly ?? false,
          decoration: InputDecoration(
            prefixIcon: widget.preIcon,
            suffixIcon: widget.postIcon,
            counter: const Offstage(),
            labelText: widget.label!,
            floatingLabelBehavior: widget.floatingLabel
                ? FloatingLabelBehavior.always
                : FloatingLabelBehavior.auto,
            helperText: widget.helperText,
            hintText: widget.hint,
            hintStyle: TextStyle(
              color: context.customColors.primaryColor.shade400,
              fontSize: 14.sp,
            ),
            errorText: snapShot.hasError ? snapShot.error.toString() : null,
          ),
        );
      },
    );
  }
}
