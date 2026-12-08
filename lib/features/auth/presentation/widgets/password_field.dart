import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class PasswordField extends StatefulWidget {

  final TextEditingController controller;
  final bool enabled;

  const new({
    super.key, 
    required this.controller,
    required this.enabled
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {

  
  bool _obscurePassword = true;

  void _togglePasswordVisibility () { setState(() => _obscurePassword = !_obscurePassword);}

  @override
  Widget build(BuildContext context) {

    return TextFormField(
      controller: widget.controller,
      enabled: widget.enabled,
      obscureText: _obscurePassword,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => widget.enabled ? null : (){debugPrint("submit revoked from final input (aka password )");},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }
        return null;
      },
      decoration: _inputDecoration(
        hintText: 'Password',
        prefixIcon: Icons.lock_outline,
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: AppColors.outlineGrey,
            size: 22,
          ),
          onPressed: widget.enabled ? _togglePasswordVisibility : null ,
        ),
      ),
    );
  }
}

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      hintText: hintText,
      hintStyle: const TextStyle(color: AppColors.outlineGrey),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 18, right: 10),
        child: Icon(prefixIcon, color: AppColors.outlineGrey, size: 22),
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      suffixIcon: suffixIcon != null
          ? Padding(
              padding: const EdgeInsets.only(right: 8),
              child: suffixIcon,
            )
          : null,
      enabledBorder: _border(AppColors.outlineGrey),
      disabledBorder: _border(AppColors.outlineGrey.withValues(alpha: 0.4)),
      focusedBorder: _border(AppColors.green),
      errorBorder: _border(Colors.red),
      focusedErrorBorder: _border(Colors.red),
    );
  }
    OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: color),
    );
  }
