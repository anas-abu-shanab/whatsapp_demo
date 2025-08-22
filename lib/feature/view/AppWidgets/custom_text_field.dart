import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_demo/util/app_dimen.dart';

import '../../../util/app_color.dart';
import '../../../util/app_style.dart';
import '../../../util/managers/font_manager.dart';

class CustomTextField extends StatelessWidget
{
  const CustomTextField({
    super.key,
    this.controller,
    this.hintText,
    this.keyboardType,
    this.withPrefix = false,
    this.withSuffix = false,
    this.enabled = true,
    this.inputFormatters,
    this.textAlign,
    this.focusNode, this.onChange, this.style,
  });

  final TextEditingController? controller;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool withPrefix;
  final bool withSuffix;
  final bool enabled;
  final List<TextInputFormatter>? inputFormatters;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final Function(String)? onChange;
  final TextStyle? style;

  @override
  Widget build(BuildContext context)
  {
    return TextFormField(
      focusNode: focusNode,
      textAlign: textAlign ?? TextAlign.start,
      controller: controller,
      keyboardType: keyboardType ?? TextInputType.text,
      inputFormatters: inputFormatters,
      cursorColor: AppColors.secondaryColor,
      cursorWidth: AppDimen.w3,
      style: style ?? textFieldStyle(),
      onChanged: (value) {
        if (onChange != null) onChange!(value);
      },
      decoration: InputDecoration(
        enabled: enabled,
        focusColor: AppColors.secondaryColor,
        hintText: hintText,
        hintStyle: hintTextStyle(),
        contentPadding: EdgeInsets.only(top: AppDimen.h12 , bottom: AppDimen.h8),
        prefixIcon: withPrefix ? Padding(
            padding: EdgeInsets.only(right: AppDimen.w10, top: AppDimen.h8,bottom: AppDimen.h8),
            child: Text("+" , style: TextStyle(fontSize: FontSize.s35 , color: AppColors.greyColor600),),
          ) : null,
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixIcon: withSuffix ? Padding(
          padding: EdgeInsets.only(right: AppDimen.w10, top: AppDimen.h8,bottom: AppDimen.h8),
          child: Icon(Icons.arrow_drop_down , size: AppDimen.r60, color: AppColors.secondaryColor,),
        ) : null,
        suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.secondaryColor, width: 1.5),
        ),

        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.secondaryColor, width: 2),
        ),
        disabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.secondaryColor, width: 1.5),
        ),
      ),
    );
  }
}
