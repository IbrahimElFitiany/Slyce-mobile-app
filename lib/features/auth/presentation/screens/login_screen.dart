import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:slyce/features/auth/presentation/controllers/login_screen_controller.dart';
import 'package:slyce/features/auth/presentation/widgets/login_button.dart';
import 'package:slyce/features/auth/presentation/widgets/password_field.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/error_messages.dart';
import 'package:slyce/shared/widgets/app_snackbar.dart';

class LoginScreen extends ConsumerStatefulWidget {

  const new({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {

  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  
  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _onForgotPassword () {
    context.push("/forgot-password");
  }

  @override
  Widget build(BuildContext context) {
    
    final controller = ref.read(loginScreenControllerProvider.notifier);
    final loginState = ref.watch(loginScreenControllerProvider);
    final isSubmitting = loginState.isLoading;
    
    ref.listen<AsyncValue<void>>(loginScreenControllerProvider, (previous, next) {
      if (next.hasError && !next.isLoading) {
        showErrorSnackBar(
          context,
          networkErrorMessage(next.error!, badRequestMessage: 'Wrong email or password.'),
        );
      }
    });


    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SingleChildScrollView(
        child: Column(
          children: [
            
            // Top Skip Action
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: isSubmitting ? null : controller.skipLogin,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.charcoal,
                  ),
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.charcoal,
                    ),
                  ),
                ),
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 55, horizontal: 30),
              child: Column(
                children: [
              
                  //slyce logo
                  Center(child: Image.asset('assets/images/Slyce-logo.png', width: 265)),
                  
                  SizedBox(height: 70),
                  
                  //form
                  Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        
                        TextFormField(
                          controller: _email,
                          enabled: !isSubmitting,
                          keyboardType:TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!value.contains("@")){
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                          decoration: _inputDecoration(
                            hintText: 'Email',
                            prefixIcon: Icons.email_outlined,
                          ),
                        ),
                        const SizedBox(height: 13),
                        PasswordField(controller: _password, enabled: !isSubmitting),
                              
                        //fogot password?
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: isSubmitting ? null : _onForgotPassword,
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color: AppColors.outlineGrey,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                                  
                        const SizedBox(height: 40),
                                  
                        LoginButton(
                          isLoading: isSubmitting,
                          onPressed: () {
                            if (_formKey.currentState!.validate()){
                              controller.onLogin(email: _email.text, password: _password.text);
                            }
                          }
                        ),
                      ],
                    ),
                  ),
                  
                  const _OrDivider(),
                  _GoogleSignInButton( enabled: !isSubmitting, onPressed: controller.onGoogleSignIn),
        
                  const SizedBox(height: 20),
        
                  // Bottom Sign-Up Anchor
                  _SignUpPrompt(enabled: !isSubmitting),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


OutlineInputBorder _border(Color color) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: color),
  );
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

class _OrDivider extends StatelessWidget {

  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        children: [
          Expanded(child: Divider( color: AppColors.outlineGrey)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'or',
              style: TextStyle(color: AppColors.outlineGrey, fontSize: 13),
            ),
          ),
          Expanded( child: Divider( color: AppColors.outlineGrey)),
        ],
      ),
    );
  }
}

class _GoogleSignInButton extends StatelessWidget {

  final bool enabled;
  final VoidCallback onPressed;

  const new({
    required this.enabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: OutlinedButton(
        onPressed: enabled ? onPressed : null,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          side: const BorderSide(color: AppColors.outlineGrey),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 12,
          children: [
            SvgPicture.asset(
              'assets/icons/google.svg',
              width: 22,
              height: 22,
            ),          
            Text(
              'Sign up with Google',
              style: TextStyle(
                color: AppColors.charcoal,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SignUpPrompt extends StatelessWidget {

  final bool enabled;

  const new({required this.enabled});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Don't have an account?",
          style: TextStyle(
            color: AppColors.grey, 
            fontSize: 12,
            fontWeight: FontWeight.w600
          ),
        ),
        TextButton(
          onPressed: enabled ? () => context.push('/register') : null,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          ),
          child: const Text(
            'Sign up',
            style: TextStyle(
              color: AppColors.charcoal,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}