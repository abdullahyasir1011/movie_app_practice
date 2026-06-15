import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.icon,
    required this.controller,
    this.errorText,
    this.isPassword = false,
  });

  final String hintText;
  final IconData? icon;
  final TextEditingController controller;
  final String? errorText;
  final bool isPassword;
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 340,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 49,
            decoration: BoxDecoration(
              color: AppColors.darkGrey,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.errorText != null
                    ? Colors.red
                    : AppColors.textFieldGrey,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    obscureText: widget.isPassword ? _obscureText : false,
                    style: TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      hintText: widget.hintText,
                      hintStyle: TextStyle(
                        color: AppColors.hintTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      // suffixIcon: widget.icon != null
                      //     ? Icon(widget.icon, color: AppColors.hintTextColor)
                      //     : null,
                      suffixIcon: widget.icon != null
                          ? IconButton(
                              icon: Icon(
                                widget.isPassword
                                    ? (_obscureText
                                          ? Icons.visibility_off
                                          : Icons.visibility)
                                    : widget.icon,
                                color: AppColors.hintTextColor,
                              ),
                              onPressed: () {
                                if (widget.isPassword) {
                                  setState(() {
                                    _obscureText = !_obscureText;
                                  });
                                }
                              },
                            )
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (widget.errorText != null)
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 4),
              child: Text(
                widget.errorText!,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}
