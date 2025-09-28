import 'package:event_planning_app/core/imports.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final String text;
  final Color textColor;
  final String? icon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final int maxLines;
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.text,
    this.icon,
    this.obscureText = false, required this.textColor, this.validator, this.maxLines = 1,
  });
  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _obsecured;

  @override
  void initState() {
    super.initState();
    _obsecured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    var outlineInputBorder = OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.purpleColor));
    return TextFormField(
      maxLines: widget.maxLines,
      autovalidateMode: AutovalidateMode.onUnfocus,
      validator: widget.validator,
      controller: widget.controller,
      obscureText: _obsecured,
      style: AppTextStyle.medium16,
      decoration: InputDecoration(
          hintText: widget.text,
          hintStyle: AppTextStyle.medium16.copyWith(color: widget.textColor),
          prefixIcon: widget.icon != null ? Image.asset(widget.icon!):null,
          suffixIcon: widget.obscureText
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _obsecured = !_obsecured;
                    });
                  },
                  icon: _obsecured
                      ? const Icon(
                          Icons.visibility_off,
                          color: AppColors.whiteColor,
                        )
                      : const Icon(
                          Icons.visibility,
                          color: AppColors.whiteColor,
                        ))
              : null,
          enabledBorder: outlineInputBorder,
          focusedBorder: outlineInputBorder,
          border: outlineInputBorder),
    );
  }
}
