import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String? prefixIcon;
  final RxBool? isObscure;
  final VoidCallback? onTap;
  final String? suffixIcon;
  final Color? suffixIconColor;
  final RxBool? isFocused;
  final String? label;
  final int? minLines;
  final int? maxLines;

  final bool readOnly;
  final Function(String)? onChanged;
  final VoidCallback? onSufixTap;

  const CustomTextField(
      {super.key,
      required this.hintText,
      this.isObscure,
      this.keyboardType,
      this.onChanged,
      this.minLines,
      this.maxLines,
      this.controller,
      this.readOnly = false,
      this.onTap,
      this.validator,
      required this.prefixIcon,
      this.suffixIcon,
      this.isFocused,
      this.label,
      this.suffixIconColor,
      this.onSufixTap});

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (hasFocus) {
        isFocused?.value = hasFocus;
      },
      child: Obx(() {
        final focused = isFocused?.value ?? false;
        final obscure = isObscure?.value ?? false;
        return TextFormField(
          cursorColor: Colors.black,
          keyboardType: keyboardType,
          onTap: onTap,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: controller,
          validator: validator,
          minLines: minLines ?? 1,
          maxLines: maxLines ?? 1,
          readOnly: readOnly,
          obscureText: obscure,
          onChanged: onChanged,
          decoration: InputDecoration(
            isDense: false,
            hintText: hintText,
            labelText: label,
            hintStyle: TextStyle(color: Colors.grey),
            filled: true,
            prefixIcon: prefixIcon != null
                ? SvgPicture.asset(
                    prefixIcon!,
                    fit: BoxFit.contain,
                  ).paddingOnly(left: 14, top: 16, bottom: 16, right: 6)
                : null,
            suffixIcon: isObscure != null
                ? GestureDetector(
                    onTap: onSufixTap,
                    child: SvgPicture.asset(
                      obscure
                          ? "assets/icons/eye_off.svg"
                          : "assets/icons/eye.svg",
                    ),
                  ).marginAll(20)
                : suffixIcon != null
                    ? GestureDetector(
                        onTap: onSufixTap,
                        child: SvgPicture.asset(
                          suffixIcon!,
                          fit: BoxFit.contain,
                        ).paddingOnly(left: 16, top: 15, bottom: 15, right: 6),
                      )
                    : null,
            floatingLabelStyle: TextStyle(
              color: Appcolor.primaryColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            fillColor:
                focused ? Appcolor.selectedBackground : Appcolor.whiteColor,
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    BorderSide(width: 0.5, color: Appcolor.strokeColor)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(width: 1, color: Appcolor.primaryColor)),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(width: 1, color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(width: 1, color: Colors.red),
            ),
            // contentPadding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            contentPadding: prefixIcon != null
                ? EdgeInsets.only(left: 8, top: 15, bottom: 15, right: 15)
                : EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          ),
        );
      }),
    );
  }
}
