import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gahez_egypt/core/utils/assets.dart';
import 'package:gahez_egypt/core/utils/constants.dart';

class GahezTextField extends StatefulWidget {
  const GahezTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.hint,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.enabled = true,
    this.autovalidateOnUserInteraction = true,
    this.minLines = 1,
    this.maxLines = 1,
    this.fillColor,
    this.borderColor = kPrimaryColor, // أخضر
    this.radius = 12,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 12,
    ),
  });

  final TextEditingController controller;
  final FocusNode? focusNode;

  /// نص الـ hint
  final String? hint;

  /// ويدجت كاملة كـ prefix/suffix (أفضل من الأيقونات فقط لو عايز ويدجت معقدة)
  final Widget? prefix;
  final Widget? suffix;

  /// بدائل سريعة لو عايز أيقونة بس
  final IconData? prefixIcon;
  final IconData? suffixIcon;

  /// جعل الحقل كلمة مرور + زر إظهار/إخفاء تلقائي
  final bool isPassword;

  /// Validator خارجي (بيرجع رسالة الخطأ أو null)
  final String? Function(String? value)? validator;

  final void Function(String value)? onChanged;
  final void Function(String value)? onFieldSubmitted;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;

  final bool enabled;

  /// يفعل autovalidate عند تفاعل المستخدم (افتراضي: نعم)
  final bool autovalidateOnUserInteraction;

  final int minLines;
  final int maxLines;

  final Color? fillColor;
  final Color borderColor;
  final double radius;
  final EdgeInsets contentPadding;

  @override
  State<GahezTextField> createState() => _GahezTextFieldState();
}

class _GahezTextFieldState extends State<GahezTextField> {
  late bool _obscure;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
    _focusNode = widget.focusNode ?? FocusNode();

    // لما نفقد الفوكس نعمل validate لو auto مفعّل
    _focusNode.addListener(() {
      if (!mounted) return;
      if (!_focusNode.hasFocus && widget.autovalidateOnUserInteraction) {
        Form.of(context).validate();
      }
      setState(() {}); // لإعادة رسم الحدود النشطة
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.radius),
      borderSide: BorderSide(color: widget.borderColor, width: 1),
    );

    final greyOutline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.radius),
      borderSide: BorderSide(
        color: widget.borderColor.withOpacity(.35),
        width: 1,
      ),
    );

    return TextFormField(
      cursorColor: kPrimaryColor,
      controller: widget.controller,
      focusNode: _focusNode,
      obscureText: _obscure,
      enabled: widget.enabled,
      minLines: widget.minLines,
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      autovalidateMode: widget.autovalidateOnUserInteraction
          ? AutovalidateMode.onUserInteraction
          : AutovalidateMode.disabled,
      validator: widget.validator,
      onChanged: (v) {
        // لو المستخدم "كمّل" (مثلاً طول معين) نعمل validate فوري
        if (widget.autovalidateOnUserInteraction && v.isNotEmpty) {
          Form.of(context).validate();
        }
        widget.onChanged?.call(v);
      },
      onFieldSubmitted: (v) {
        // validate عند الضغط Enter/Done
        if (widget.autovalidateOnUserInteraction) {
          Form.of(context).validate();
        }
        widget.onFieldSubmitted?.call(v);
      },
      //  textDirection: TextDirection.rtl, // لأن الحقول بالعربي
      decoration: InputDecoration(
        isDense: true,
        filled: widget.fillColor != null,
        fillColor: widget.fillColor,
        hintText: widget.hint,
        hintStyle: TextStyle(
          color: kGreyTextColor,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 1.33,
        ),
        // hintTextDirection: TextDirection.rtl,
        contentPadding: widget.contentPadding,

        // حدود
        enabledBorder: greyOutline,
        focusedBorder: outline,
        errorBorder: outline.copyWith(
          borderSide: BorderSide(color: Colors.red.shade600, width: 1),
        ),
        focusedErrorBorder: outline.copyWith(
          borderSide: BorderSide(color: Colors.red.shade600, width: 1.2),
        ),

        // أيقونات/ويدجت
        prefixIcon:
            widget.prefix ??
            (widget.prefixIcon != null
                ? Icon(widget.prefixIcon, color: widget.borderColor)
                : null),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Image.asset(
                  _obscure ? AssetsData.eyeClosedIcon : AssetsData.eyeOpenIcon,
                  color: widget.borderColor,
                ),
              )
            : widget.suffix ??
                  (widget.suffixIcon != null
                      ? Icon(widget.suffixIcon, color: widget.borderColor)
                      : null),
      ),
      style: const TextStyle(fontWeight: FontWeight.w500),
    );
  }
}
